From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexa: buildGo125Module -> buildGoModule
Date: Tue, 01 Sep 2026 16:04:16 +0000
Message-ID: <557815.c5496789477@nixpkgs.nixlore.dev>
In-Reply-To: <557815@nixpkgs.nixlore.dev>
References: <557815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557815#issuecomment-5496789477
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 557815`
Commit: [`12a349dc1b5b0557a80e18dd9187757f65b2d305`](https://github.com/NixOS/nixpkgs/commit/12a349dc1b5b0557a80e18dd9187757f65b2d305) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12a349dc1b5b0557a80e18dd9187757f65b2d305..pull/557815/head))
Merge: [`fddab09f19e679c700cbde5ad9d98259fbe69b04`](https://github.com/NixOS/nixpkgs/commit/fddab09f19e679c700cbde5ad9d98259fbe69b04)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33527804602/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/2q8c162hqf4y0z5zhlfsw6ngbffjr7fn-nexa-0.2.73
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4h9cvf6f08lg618zfcdkyll35lchgm5y-nexa-0.2.73
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nexa

---
### `aarch64-linux`
:x: 1 package failed to build:

- nexa

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- nexa
