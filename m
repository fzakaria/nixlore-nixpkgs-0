From: "krizSolution" <krizSolution@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-drm
Date: Thu, 16 Oct 2025 13:16:58 +0000
Message-ID: <452057.c3410852749@nixpkgs.nixlore.dev>
In-Reply-To: <452057@nixpkgs.nixlore.dev>
References: <452057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452057#issuecomment-3410852749
X-GitHub-Login: krizSolution
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you need to add it in your nix command features with flags ` --experimental-features 'nix-command flakes'` and it should work.

yeah, tried that
`$ sudo nixos-rebuild build --experimental-features 'nix-command flakes'
/run/current-system/sw/bin/nixos-rebuild: unknown option `--experimental-features'`

and
`$ sudo nix upgrade-nix --experimental-features 'nix-command flakes'
error: Nix on NixOS must be upgraded via 'nixos-rebuild'`

so where to put those flags?
