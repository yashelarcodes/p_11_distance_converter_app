<html>
    <head>
        <title>
            Distance Converter App
        </title>
        <style>
            *{
                font-size:40px;
                text-align: center;

            }
            body{
                background-color: beige;
            }
            .fc{
                border: solid;
                padding: 2%;
                width: 70%;
                margin: auto;
                border-radius:30px;
            }
        </style>
    </head>
    <body>
        <h1>Distance Converter App</h1>
        <div class = "fc">
            <form>
                <label>Distance</label>
                <input type = "number"
                    step = "0.01"
                    name = "distance"
                    placeholder="Enter Distance"
                    />
                    <br/><br/>
                    <label>Source</label>
                    <select name ="src">
                        <option name = "km">km</option>
                        <option name = "m">m</option>
                        <option name = "mi">mi</option>
                    </select>
                    <label>Destination</label>
                    <select name = "dest">
                        <option name = "km">km</option>
                        <option name = "m">m</option>
                        <option name = "mi">mi</option>
                    </select>
                    <input type = "submit"
                        value = "Convert"
                        name = "btn"
                    />
            </form>
        </div>
        <br/>
            <%
                if(request.getParameter("btn")!=null)
                {
                    String msg = "";
                    try
                    {
                        double distance = Double.parseDouble(request.getParameter("distance"));
                        String src = request.getParameter("src");
                        String dest = request.getParameter("dest");
                        
                        double ans = 0.0;
                        if(src.equals("km"))
                        {
                            if(dest.equals("km"))
                            {
                                ans = distance;
                                msg = distance + " in km = "+ String.format("%.2f",ans)+" in km ";
                                out.println(msg);
                            }
                            else if(dest.equals("m"))
                               {
                                    ans = distance * 1000;
                                    msg = distance + " in km = "+ String.format("%.2f",ans)+" in m ";
                                    out.println(msg);
                                }
                            else if(dest.equals("mi"))
                                {
                                    ans = distance * 0.621;
                                    msg = distance + " in km = "+ String.format("%.2f",ans)+" in mi ";
                                    out.println(msg);
                                }
                        }
                        else if(src.equals("m"))
                        {
                            if(dest.equals("km"))
                            {
                                ans = distance / 1000;
                                msg = distance + " in m = "+ String.format("%.2f",ans)+" in km ";
                                out.println(msg);
                            }
                            else if(dest.equals("m"))
                               {
                                    ans = distance;
                                    msg = distance + " in m = "+ String.format("%.2f",ans)+" in m ";
                                    out.println(msg);
                                }
                            else if(dest.equals("mi"))
                                {
                                    ans = distance * 0.000621;
                                    msg = distance + " in m = "+ String.format("%.2f",ans)+" in mi ";
                                    out.println(msg);
                                }           
                        }
                        else if(src.equals("mi"))
                        {
                            if(dest.equals("km"))
                            {
                                ans = distance * 1.60934;
                                msg = distance + " in mi = "+ String.format("%.2f",ans)+" in km ";
                                out.println(msg);
                            }
                            else if(dest.equals("m"))
                               {
                                    ans = distance * 1609.34;
                                    msg = distance + " in mi = "+ String.format("%.2f",ans)+" in m ";
                                    out.println(msg);
                                }
                            else if(dest.equals("mi"))
                                {
                                    ans = distance ;
                                    msg = distance + " in mi = "+ String.format("%.2f",ans)+" in mi ";
                                    out.println(msg);
                                }           
                        }
                        else
                        {
                            out.println("wrong Selection");
                        }
                    }
                    catch(NumberFormatException e)
                    {
                        msg = "distance Shuold be in numbers only";
                    }
                }
            %>
    </body>
</html>