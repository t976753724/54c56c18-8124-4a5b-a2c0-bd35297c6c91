--所有代码在一个循环中执行，有可开垦空地的时候长按5秒钟，有可种植空地的时候从指定的物种按下滑动到可种植地块，有可升级图标的时候按住5秒钟，有可浇水图标的时候按住5秒钟
--全部使用find_image，点击坐标使用返回的click_x和click_y
--优先种植

--返回主菜单
local img_back= find_image("游戏结束返回主菜单.png",1,0.7)
if img_back then
    device.tap(img_back.click_x, img_back.click_y)
    sleep(4000)
    end
    img_back = find_image("开始2.png",2,0.7) or find_image("开始.png",2,0.7) or find_image("开始3.png",2,0.7)
    if img_back then
        device.tap(img_back.click_x, img_back.click_y)
        sleep(4000)
    end
while true do
    local img = find_image("可开垦空地.png",2,0.7)
    if img then
        device.touch("down", img.click_x, img.click_y)
        sleep(4000)
        device.touch("up", img.click_x, img.click_y)
         sleep(500)
    end
    
    img = find_image("可种植空地.png",1) or find_image("可种植空地2.png",1,0.7)
    if img then
        local crop =find_image("土豆.png",1,0.7) or find_image("小麦.png",1,0.7) or find_image("棉花.png",1,0.7) or find_image("白萝卜.png",1,0.7) or find_image("竹笋.png",1,0.7) or find_image("花生.png",1,0.7) or find_image("葫芦.png",1,0.7)
        if crop then
            device.touch("down", crop.click_x, crop.click_y)
            sleep(500)
            device.touch("move", img.click_x, img.click_y)
            sleep(500)
            device.touch("up", img.click_x, img.click_y)
        end
    end
     sleep(5000)
      img = find_image("可升级.png",1,0.7)
    if img then
        device.touch("down", img.click_x, img.click_y)
        sleep(4000)
        device.touch("up", img.click_x, img.click_y)
          sleep(1000)
    end
    
      img = find_image("需要浇水.png",3,0.7)
    if img then
        device.touch("down", img.click_x, img.click_y+50)
        sleep(4000)
        device.touch("up", img.click_x, img.click_y+50)
    end
    
  
    img = find_image("游戏结束返回主菜单.png",1,0.7)
    if img then
        device.tap(img.click_x, img.click_y)
        sleep(1000)
        break
    end
    
    sleep(1000)
    ::continue::
end

