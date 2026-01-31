//
//  ContentView.swift
//  TipCalculatorApp
//
//  Created by Tarek on 1/30/26.
//


import SwiftUI

struct ContentView: View {
    // Step 2: State variables
    @State private var billAmount: Double = 0
    @State private var tipPercentage: Double = 15
    @State private var numberOfPeople: Double = 1
    @State private var showResults: Bool = false

    // Step 2: Computed properties
    private var tipAmount: Double {
        billAmount * tipPercentage / 100
    }

    private var totalAmount: Double {
        billAmount + tipAmount
    }

    private var amountPerPerson: Double {
        // Ensure we never divide by 0
        let people = max(1, Int(numberOfPeople.rounded()))
        return totalAmount / Double(people)
    }

    var body: some View {
        VStack(spacing: 24) {
            Spacer(minLength: 8)

            // Step 3: Title
            Text("Tip Calculator")
                .font(.largeTitle)
                .fontWeight(.bold)

            // Step 3: Input sliders
            VStack(spacing: 18) {

                // Bill Amount Slider
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Bill Amount")
                        Spacer()
                        Text("\(billAmount, format: .currency(code: "USD"))")
                            .fontWeight(.semibold)
                    }

                    Slider(value: $billAmount, in: 0...500, step: 1)
                }

                // Tip Percentage Slider
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Tip Percentage")
                        Spacer()
                        Text("\(Int(tipPercentage))%")
                            .fontWeight(.semibold)
                    }

                    Slider(value: $tipPercentage, in: 0...30, step: 1)
                }

                // Number of People Slider
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Number of People")
                        Spacer()
                        Text("\(Int(numberOfPeople))")
                            .fontWeight(.semibold)
                    }

                    Slider(value: $numberOfPeople, in: 1...20, step: 1)
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(16)

            // Step 3: Conditional Results
            if showResults {
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Tip:")
                        Spacer()
                        Text("\(tipAmount, format: .currency(code: "USD"))")
                            .fontWeight(.semibold)
                    }

                    HStack {
                        Text("Total:")
                        Spacer()
                        Text("\(totalAmount, format: .currency(code: "USD"))")
                            .fontWeight(.semibold)
                    }

                    HStack {
                        Text("Per Person:")
                        Spacer()
                        Text("\(amountPerPerson, format: .currency(code: "USD"))")
                            .fontWeight(.semibold)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .shadow(radius: 6)
                .transition(.opacity.combined(with: .move(edge: .bottom)))
            }

            // Step 3: Toggle button
            Button {
                withAnimation {
                    showResults.toggle()
                }
            } label: {
                Text(showResults ? "Hide Results" : "Calculate")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(showResults ? Color.red : Color.blue)
                    .cornerRadius(12)
                    .shadow(radius: 6)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground).ignoresSafeArea())
    }
}

#Preview {
    ContentView()
}
