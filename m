From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/vesktop: vencord.useSystem broken
Date: Tue, 17 Nov 2026 21:23:32 +0000
Message-ID: <584740.c6961404780@nixpkgs.nixlore.dev>
In-Reply-To: <584740@nixpkgs.nixlore.dev>
References: <584740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584740#issuecomment-6961404780
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking whether this still reproduces on current `nixpkgs-unstable`.

Repro steps (data point, not definitive): `nixos@nixos` on NixOS-WSL with Hyprland, `programs.vesktop` with `vencord.useSystem = true`, `system.stateVersion = "26.11"`, `nixpkgs-unstable @ 1c872b8c` (vesktop 1.6.9, vencord 1.15.17). Vesktop loads Discord to a usable UI and vencord is used from the store path (as intended).

The system vencord points at `/nix/store/bkkbqpknppn0dql06c9xmxnwxq8nj2d4-vencord` as expected. No webpack patch errors.

Vesktop works on this machine with `useSystem`, so whichever gap made it fail at filing time appears to be closed on unstable today. If you can reproduce against current unstable (with a fresh `nix flake update`), please share the vescktop/vencord revisions you're on — likely a stale-build case rather than an active bug.
