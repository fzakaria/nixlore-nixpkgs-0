From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `nixos/`: remove references to the xorg namespace
Date: Mon, 26 Jan 2026 15:54:43 +0000
Message-ID: <482828.c3800330914@nixpkgs.nixlore.dev>
In-Reply-To: <482828@nixpkgs.nixlore.dev>
References: <482828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482828#issuecomment-3800330914
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `xf86-input-evdev.out` here should be `pkgs.xf86-input-evdev.out` instead:

https://github.com/NixOS/nixpkgs/blob/91935c000c949c6bb87b6040fc6c69088f67d0f9/nixos/modules/services/x11/xserver.nix#L880

And here, in the second line, `mkfontscale` should be `mkfontdir`:

https://github.com/NixOS/nixpkgs/blob/b1d1fb088c089c63dd76babd023f2d00e093c2ce/nixos/modules/config/fonts/fontdir.nix#L23-L24
