From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Sat, 05 Dec 2026 11:15:43 +0000
Message-ID: <597629.c7437050464@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7437050464
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My theory is that running it insite screen or tmux in detached mode outside Desktop Session would fix it. I will try that next time.

I don't think this will help, we already run switch-to-configuration-ng inside systemd-run exactly to avoid things like SSH disconnects from aborting the switch.

This is why I really don't think there is anything else nixos-rebuild can do here and if there is any issue is probably in switch-to-configuration-ng.
