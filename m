From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity_4: init at 4.0.0
Date: Mon, 07 Sep 2026 12:57:14 +0000
Message-ID: <559623.c5570973327@nixpkgs.nixlore.dev>
In-Reply-To: <559623@nixpkgs.nixlore.dev>
References: <559623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559623#issuecomment-5570973327
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 559623`
Commit: [`a87b9587da72fdf2b8545c02e02755cfeaf1aea2`](https://github.com/NixOS/nixpkgs/commit/a87b9587da72fdf2b8545c02e02755cfeaf1aea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a87b9587da72fdf2b8545c02e02755cfeaf1aea2..pull/559623/head))
Merge: [`eb1d3b13813452842f0a6dc471fae6646bd7f22a`](https://github.com/NixOS/nixpkgs/commit/eb1d3b13813452842f0a6dc471fae6646bd7f22a)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/34118778456/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/825868rraggv93fs4s644yw3qg1x4ini-audacity-3.7.9
```
---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- audacity
:white_check_mark: 1 package built:

- audacity_3
