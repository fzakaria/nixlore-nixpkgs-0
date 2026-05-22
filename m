From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: remove broken package with no live upstream
Date: Fri, 22 May 2026 12:42:12 +0000
Message-ID: <522784.c4518731512@nixpkgs.nixlore.dev>
In-Reply-To: <522784@nixpkgs.nixlore.dev>
References: <522784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522784#issuecomment-4518731512
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still seeing a couple of mentions of `termite` that should probably be removed in the following files:
> 
> ```
> nixos/tests/terminal-emulators.nix
> nixos/modules/programs/wayland/sway.nix
> nixos/modules/programs/wayland/river.nix
> pkgs/README.md
> pkgs/by-name/vt/vte/package.nix
> ```
> 
> E.g., `nixosTests.terminal-emulators.termite` currently throws. It should probably just be removed instead.

Thanks this was a glaring oversight on my part, I just ran the all-terminfo test that was in my test set, should have just grepped the tree for the few seconds it took.
