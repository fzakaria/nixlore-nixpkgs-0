From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Sun, 15 Mar 2026 10:37:20 +0000
Message-ID: <500035.c4062740109@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4062740109
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is the bootloader activation scripts, e.g.: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py.

If that is the case you may need to add a check for each different bootloader, or maybe create a post-activation script that does those checks.
