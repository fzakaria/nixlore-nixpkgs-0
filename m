From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Mon, 13 Jul 2026 22:09:24 +0000
Message-ID: <437281.c4963234579@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-4963234579
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you definitely need xwayland for steam. do you know what your steam fhsenv rootfs derivation looks like? you can find the link to it by looking in `/run/current-system/sw/bin/steam` on line 10 of the wrapper in a text editor

for example in mine I can go to `/nix/store/szqj90jwmzv6cnn99v0bzm09095zydfw-steam-1.0.0.85-fhsenv-rootfs/usr/share/icons` and the icon themes you add should be in there.

I use gnome, so this stuff is mainly set via gsettings/dconf for me. I can do some poking around in hyprland too
