From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] byedpi: add darwin support
Date: Wed, 17 Jun 2026 20:39:01 +0000
Message-ID: <532501.c4735128188@nixpkgs.nixlore.dev>
In-Reply-To: <532501@nixpkgs.nixlore.dev>
References: <532501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532501#issuecomment-4735128188
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532501`
Commit: [`09dda2be9d649318c04912c2e7a9642c6335dad3`](https://github.com/NixOS/nixpkgs/commit/09dda2be9d649318c04912c2e7a9642c6335dad3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09dda2be9d649318c04912c2e7a9642c6335dad3..pull/532501/head))
Merge: [`b3d168f70a79d18a1d18a1585eb33cbf76365ba4`](https://github.com/NixOS/nixpkgs/commit/b3d168f70a79d18a1d18a1585eb33cbf76365ba4)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27718035647/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/5f248nz32jd77mzbg48a1l4gbhihwp2h-byedpi-0.17.3
```
---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- byedpi
