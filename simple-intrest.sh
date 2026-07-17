#!/bin/bash
#
# simple-interest.sh
# Calculates Simple Interest based on user input.
#
# Formula: SI = (Principal * Rate * Time) / 100
# Total Amount = Principal + SI

echo "===== Simple Interest Calculator ====="

# Read Principal amount
read -p "Enter Principal amount: " principal

# Read Rate of Interest
read -p "Enter Rate of Interest (% per annum): " roi

# Read Time period
read -p "Enter Time period (in years): " time

# Validate inputs are not empty
if [[ -z "$principal" || -z "$roi" || -z "$time" ]]; then
    echo "Error: Principal, Rate of Interest, and Time period are all required."
    exit 1
fi

# Validate inputs are numeric (allows decimals)
re='^[0-9]+([.][0-9]+)?$'
if ! [[ $principal =~ $re && $roi =~ $re && $time =~ $re ]]; then
    echo "Error: Please enter valid numeric values."
    exit 1
fi

# Calculate Simple Interest using bc for decimal precision
simple_interest=$(echo "scale=2; ($principal * $roi * $time) / 100" | bc)
total_amount=$(echo "scale=2; $principal + $simple_interest" | bc)

# Display results
echo ""
echo "----------------------------------------"
echo "Principal Amount   : $principal"
echo "Rate of Interest    : $roi% per annum"
echo "Time Period          : $time year(s)"
echo "----------------------------------------"
echo "Simple Interest      : $simple_interest"
echo "Total Amount          : $total_amount"
echo "----------------------------------------"
