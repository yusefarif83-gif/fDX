if not game:IsLoaded() then
    game.Loaded:Wait()
end

if _G.IsOpened then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "System QR7",
        Text = "تم تفعيل السكريبت مسبقاً، اعد الدخول لتشغيله مجدداً",
        Duration = 5
    })
    local vu1 = Instance.new("Sound", game.Workspace)
    vu1.SoundId = "rbxassetid://17692186249"
    vu1.Volume = 10
    vu1.Ended:Connect(function()
        vu1:Destroy()
    end)
    local v2 = vu1
    vu1.Play(v2)
else
    _G.IsOpened = true
    
    spawn(function()
        while true do
            if table.find(loadstring(game:HttpGet("https://raw.githubusercontent.com/Hm5011/hussain/refs/heads/main/Blacklist"))(), tostring(game.Players.LocalPlayer.UserId)) then
                local v3 = game.Players.LocalPlayer
                local vu4 = Instance.new("ScreenGui", v3:WaitForChild("PlayerGui"))
                vu4.ResetOnSpawn = false
                vu4.IgnoreGuiInset = true
                
                local v5, v6, v7 = pairs(game.CoreGui:GetDescendants())
                while true do
                    local v8, v9 = v5(v6, v7)
                    if v8 == nil then
                        break
                    end
                    v7 = v8
                    if v9:IsA("ScreenGui") and (v9 ~= vu4 and v9.Enabled) then
                        v9.Enabled = false
                    end
                end
                
                local v10, v11, v12 = pairs(game.Players.LocalPlayer.PlayerGui:GetDescendants())
                while true do
                    local v13, v14 = v10(v11, v12)
                    if v13 == nil then
                        break
                    end
                    v12 = v13
                    if v14:IsA("ScreenGui") and (v14 ~= vu4 and v14.Enabled) then
                        v14.Enabled = false
                    end
                end
                
                local v15 = Instance.new("Frame", vu4)
                v15.Size = UDim2.new(1, 0, 1, 0)
                v15.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                v15.BorderSizePixel = 0
                v15.ZIndex = 10
                
                local v16 = Instance.new("TextLabel", v15)
                v16.Size = UDim2.new(0.8, 0, 0.6, 0)
                v16.Position = UDim2.new(0.1, 0, 0.2, 0)
                v16.Text = "تم حظرك من هذا السكريبت بواسطة المطور ونتيجة سوء الاستخدام. لطلب فك الحظر، يرجى فتح تكت في سيرف QR7."
                v16.TextColor3 = Color3.fromRGB(255, 215, 0)
                v16.TextScaled = true
                v16.BackgroundTransparency = 1
                v16.Font = Enum.Font.SourceSansBold
                v16.TextWrapped = true
                v16.ZIndex = 11
                
                local vu17 = Instance.new("TextLabel", v15)
                vu17.Size = UDim2.new(0.2, 0, 0.1, 0)
                vu17.Position = UDim2.new(0.05, 0, 0.85, 0)
                vu17.TextColor3 = Color3.fromRGB(255, 215, 0)
                vu17.TextScaled = true
                vu17.BackgroundTransparency = 1
                vu17.Font = Enum.Font.SourceSansBold
                vu17.Text = "20"
                vu17.ZIndex = 12
                
                spawn(function()
                    for v18 = tonumber(vu17.Text), 0, - 1 do
                        vu17.Text = tostring(v18)
                        wait(1)
                    end
                    pcall(function()
                        vu4:Destroy()
                    end)
                end)
                
                while task.wait() do
                    pcall(function()
                        Instance.new("BlurEffect", game.Lighting).Size = 50
                        local v19 = Instance.new("Part")
                        v19.Parent = workspace
                        v19.Size = Vector3.
