From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-rpi: warn to drop in the future
Date: Sat, 26 Sep 2026 00:01:08 +0000
Message-ID: <477665.c5841285714@nixpkgs.nixlore.dev>
In-Reply-To: <477665@nixpkgs.nixlore.dev>
References: <477665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477665#issuecomment-5841285714
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `nixos-hardware` only supports raspberry 2, 3, 4, and 5, where as nixpkgs previously provided kernels for 1, 2, 3, and 4. I have what I'm pretty sure is a raspberry pi 1B, which does not appear to be supported in `nixos-hardware`. Just using the rpi 2 kernel wouldn't work since the rpi2 is armv7 while the rpi1 is armv6. Also this PR did not update `nixos/modules/installer/sd-card/sd-image-raspberrypi.nix`, which still references `linuxKernel.packages.linux_rpi1`.
