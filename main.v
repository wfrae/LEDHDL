module led (
    input sys_clk,
    input sys_rst_n,
    output reg [5:0] led
);

// counts clock cycles to create a .5 delay for the LED blinking
reg [23:0] counter; 

always @(posedge sys_clk or negedge sys_rst_n) begin
  if (!sys_rst_n)
    counter <= 24'h0; //resets counter to 0
  else if (counter < 24'd13499999)
    counter <= counter + 1;
else 
    counter <= 24'h0; //reset when limit reached
end

always @(posedge sys_clk or negedge sys_rst_n) begin 
    if (!sys_rst_n)
    led <= 6'b111110; //initialize state - turn led 0 and all off
    else if (counter == 24'd13499999) //change state every .5 seconds
        led <= {led[4:0], led[5]}; //rotate the bits to create a moving light effect
    else 
        led <= led; //hold the current state
end

endmodule