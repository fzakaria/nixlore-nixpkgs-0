From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd bootloop bug which could brick some devices
Date: Sat, 01 Nov 2025 02:36:12 +0000
Message-ID: <455398.c3475470497@nixpkgs.nixlore.dev>
In-Reply-To: <455398@nixpkgs.nixlore.dev>
References: <455398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455398#issuecomment-3475470497
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof, and here I was just starting to get attached to the idea of SystemD as my boot loader (-;

From what I can remember of skimming docs for NixOS bootloader stuff SystemD is the preferred/supported choice so, for that reason too, I hesitate to consider switching to Grub as a viable long-term solution.

But considering that switching did help, maybe pinging some of the maintainers could aid in getting SystemD booting again.   Running the following command shows there be a number of names;

> `vimgrep /maint/ nixos/modules/system/boot/systemd.nix nixos/modules/system/boot/systemd/**/*.nix`

...  so if anyone's got an idea of who'd be the least annoyed at `@`-ing please do
