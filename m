From: "Zerodya" <Zerodya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: Use `start-hyprland` for starting hyprland
Date: Tue, 23 Dec 2025 18:43:30 +0000
Message-ID: <471800.c3687605139@nixpkgs.nixlore.dev>
In-Reply-To: <471800@nixpkgs.nixlore.dev>
References: <471800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471800#issuecomment-3687605139
X-GitHub-Login: Zerodya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same error about flag `--watchdog-fd`. 

This happens when installing Hyprland via nixpkgs, which is older than the version installed via flakes using the Hyprland github input. Using Hyprland from the flake input fixed it for me.

More info about the different methods of installation at https://wiki.hypr.land/Nix/Hyprland-on-NixOS/
