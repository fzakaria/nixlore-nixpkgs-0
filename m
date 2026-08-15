From: "welldias" <welldias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS live USB fails to boot entirely
Date: Sat, 15 Aug 2026 01:04:08 +0000
Message-ID: <549999.c5299696415@nixpkgs.nixlore.dev>
In-Reply-To: <549999@nixpkgs.nixlore.dev>
References: <549999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549999#issuecomment-5299696415
X-GitHub-Login: welldias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with my ten years old pc. I tried a bunch of different things and nothing. I have two other laptops (Thinkpad and Samsung galaxy boot) and NixOS works perfectly in these devices.

The issue is the same: the installer freezes right after the graphical menu appears. The menu stays on the screen indefinitely, and if I press any key, I’m taken straight back to the UEFI boot menu. No errors appear—not even a single line of console output. No matter which option I choose, the behavior is always the same.

Here is how I solved the LiveCD boot issue:
At the boot menu, press the TAB key to edit the boot parameters. You’ll notice that the paths for the image and the initrd start with `/boot//nix`. In my case, those double slashes were causing the problem. Once I changed it to `/boot/nix`, everything worked perfectly.

I’m not saying your situation is exactly the same as mine, but if you haven’t tried this yet, it’s worth a shot.

https://github.com/user-attachments/assets/dc88e63f-1fc8-45aa-8ee7-7fac9a0c5844
