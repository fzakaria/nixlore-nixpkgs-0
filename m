From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles-unwrapped: 52.1 -> 60.1
Date: Mon, 24 Nov 2025 22:55:27 +0000
Message-ID: <464657.c3573059590@nixpkgs.nixlore.dev>
In-Reply-To: <464657@nixpkgs.nixlore.dev>
References: <464657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464657#issuecomment-3573059590
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good news: https://github.com/NixOS/nixpkgs/issues/359483 is resolved with this for me.

Bad news: the Wayland checkbox is not working. When I launch something with it enabled, I get:

Native package:
```
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
0100:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0100:err:winediag:nodrv_CreateWindow L"The explorer process failed to start."
0100:err:systray:initialize_systray Could not create tray window
0140:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0140:err:winediag:nodrv_CreateWindow L"Make sure that your display server is running and that its variables are set."
0140:err:tabtip:wWinMain Failed to create hwnd!
00f8:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
00f8:err:winediag:nodrv_CreateWindow L"Make sure that your display server is running and that its variables are set."
0158:err:winediag:nodrv_CreateWindow Application tried to create a window, but no driver could be loaded.
0158:err:winediag:nodrv_CreateWindow L"Make sure that your display server is running and that its variables are set."
```

Flatpak (working):
```
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
00c4:err:hid:get_container_id_for_usb_udev_device Failed to get parent device.
0100:err:waylanddrv:wayland_process_init Wayland compositor doesn't support optional zwlr_data_control_manager_v1 (clipboard functionality will be limited)
00f8:err:waylanddrv:wayland_process_init Wayland compositor doesn't support optional zwlr_data_control_manager_v1 (clipboard functionality will be limited)
0148:err:waylanddrv:wayland_process_init Wayland compositor doesn't support optional zwlr_data_control_manager_v1 (clipboard functionality will be limited)
0170:err:waylanddrv:wayland_process_init Wayland compositor doesn't support optional zwlr_data_control_manager_v1 (clipboard functionality will be limited)
```

Haven't noticed anything else not working.
