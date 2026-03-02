From: "fkokosinski" <fkokosinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubootRaspberryPiAarch64: init
Date: Mon, 02 Mar 2026 21:38:38 +0000
Message-ID: <493816.c3987056705@nixpkgs.nixlore.dev>
In-Reply-To: <493816@nixpkgs.nixlore.dev>
References: <493816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493816#issuecomment-3987056705
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Cryolitia -

Thanks for taking a look at this PR!

> I prefer to remove all the rpi uboot, like we're removing all rpi kernel in nixpkgs.

I don't have a strong opinion here, and having U-Boot in `nixos-hardware` matches my original implementation, but I reckon the situation is different in that RPi kernel builds in `nixpkgs` come from a fork, whereas the `rpi_arm64_defconfig` comes from upstream U-Boot.

I was aware that we don't want to maintain vendor forks for kernel/bootloaders in nixpkgs, but I was not aware that we don't want any U-Boot builds in nixpkgs. New U-Boot builds seem to be added pretty regularly - last one was added in October 2025: https://github.com/NixOS/nixpkgs/commit/24f5f977bbdf4d82fc43c31854d4f2ae7a180bc2.

 Is there any resource/guideline that touches on this? I might've missed something when I was searching for it.
