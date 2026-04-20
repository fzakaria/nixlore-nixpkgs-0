From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: re-install grub on package change
Date: Mon, 20 Apr 2026 18:06:08 +0000
Message-ID: <495788.c4283177375@nixpkgs.nixlore.dev>
In-Reply-To: <495788@nixpkgs.nixlore.dev>
References: <495788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495788#issuecomment-4283177375
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also updated my NixOS unstable yesterday and my grub bootloader was broken and didn't boot anymore (missing symbol `grub_cli_set_auth_needed`).. likely from this (well, not really from any changes here, but from the reinstallation not working properly)? now, my grub config is a bit odd, I use the minegrub theme and my `system.nixos.distroName = "🏳️‍⚧️"` which means that this trans flag ends up in a filename in `/boot/efi` which does sound very scary.
i fixed my issue by switching to systemd-boot and systemd-boot is happy, so I'm happy too.

just posting this fyi so this can get the appropriate attention in release notes or whatever
