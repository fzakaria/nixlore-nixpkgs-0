From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `hyprsplit`
Date: Mon, 21 Jul 2025 14:23:49 +0000
Message-ID: <427149.c3097004323@nixpkgs.nixlore.dev>
In-Reply-To: <427149@nixpkgs.nixlore.dev>
References: <427149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427149#issuecomment-3097004323
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happens if you `nix build github:nixos/nixpkgs/nixos-unstable#hyprlandPlugins.hyprsplit` (if I try it, it just downloads from the cache)? AFAICT [HM doesn't influence the derivation in any way](https://github.com/nix-community/home-manager/blob/13a83d1b6545b7f0e8f7689bad62e7a3b1d63771/modules/services/window-managers/hyprland.nix#L293)
