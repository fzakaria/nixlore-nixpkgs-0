From: "xXx-zwz-xXx" <xXx-zwz-xXx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Wed, 17 Dec 2025 16:29:16 +0000
Message-ID: <469340.c3666158200@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3666158200
X-GitHub-Login: xXx-zwz-xXx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets stuck when I run it too. I don't know enough to help proactively but might be useful to know it's effecting others. I have it in my config like on the [nix wiki](https://wiki.nixos.org/wiki/OpenTabletDriver):
```
   # Enable OpenTabletDriver
   hardware.opentabletdriver.enable = true;

   # Required by OpenTabletDriver
   hardware.uinput.enable = true;
   boot.kernelModules = [ "uinput" ];
```
