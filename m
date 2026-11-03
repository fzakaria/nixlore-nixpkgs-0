From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioquake3: 0-unstable-2026-07-19 -> 0-unstable-2026-11-04
Date: Tue, 03 Nov 2026 06:21:48 +0000
Message-ID: <582257.c6596947747@nixpkgs.nixlore.dev>
In-Reply-To: <582257@nixpkgs.nixlore.dev>
References: <582257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582257#issuecomment-6596947747
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582257`
Commit: [`7848522680b2d877378468e8127a8ef71b92e341`](https://github.com/NixOS/nixpkgs/commit/7848522680b2d877378468e8127a8ef71b92e341) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7848522680b2d877378468e8127a8ef71b92e341..pull/582257/head))
Merge: [`0927d034f2a5dfd57d8c938a7b17ce35e34863b3`](https://github.com/NixOS/nixpkgs/commit/0927d034f2a5dfd57d8c938a7b17ce35e34863b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41587344419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3frgy8f9xvmpbgaf7qjn35zd9xr789sz-quake3-demo-ioquake3-0-unstable-2026-10-12-1.11-6 \
  /nix/store/454l68zkpsljyvz8kaan3hkar8ickjqw-ioquake3-0-unstable-2026-10-12 \
  /nix/store/7wig59r86k0iirifgsb0qmprjvm1g4kg-quake3-demo-ioquake3-0-unstable-2026-10-12-1.11-6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sb65w34a1bh210n17xjmrdi54ymxg89l-quake3-demo-ioquake3-0-unstable-2026-10-12-1.11-6 \
  /nix/store/vfhdx870jk9icb7ph99rvl0v3fcw13pf-ioquake3-0-unstable-2026-10-12 \
  /nix/store/24pjfia3wxpfv1bvyqgippq7spzsavf0-quake3-demo-ioquake3-0-unstable-2026-10-12-1.11-6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34n49f26c2ljrn84r7mgzhrp1gh56h0z-quake3-demo-ioquake3-0-unstable-2026-10-12-1.11-6 \
  /nix/store/g86mapfhg5xv0phcrviw658l5xd7dm1c-quake3-demo-ioquake3-0-unstable-2026-10-12-1.11-6 \
  /nix/store/bqvd8n528781b47xkbp895g8i1zxakzp-ioquake3-0-unstable-2026-10-12
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 3 packages built:

- ioquake3
- quake3demo
- quake3demo-hires

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 3 packages built:

- ioquake3
- quake3demo
- quake3demo-hires

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- quake3arena
- quake3arena-hires

  :white_check_mark: 3 packages built:

- ioquake3
- quake3demo
- quake3demo-hires
