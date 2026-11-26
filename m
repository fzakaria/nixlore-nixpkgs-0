From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] palp: enable building all dimensions and use package checks
Date: Thu, 26 Nov 2026 14:24:03 +0000
Message-ID: <592828.c7194766687@nixpkgs.nixlore.dev>
In-Reply-To: <592828@nixpkgs.nixlore.dev>
References: <592828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592828#issuecomment-7194766687
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 592828 -p palp`
Commit: [`e06d67d147923536caf6292b7616f8fb2e122bb6`](https://github.com/NixOS/nixpkgs/commit/e06d67d147923536caf6292b7616f8fb2e122bb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e06d67d147923536caf6292b7616f8fb2e122bb6..pull/592828/head))
Merge: [`03376be545f8cca3802e7d61d701ab121a27beb3`](https://github.com/NixOS/nixpkgs/commit/03376be545f8cca3802e7d61d701ab121a27beb3)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/45837320314/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/5ixmfvj3krip3bcrnpfm1nv6dzj4np8z-palp-2.21
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ygwhkqxb87hz9gdc5qvrkss2wdki4ycg-palp-2.21
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/nw3jlhlc4pydcry4dcfgqjs648g4gwyl-palp-2.21
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- palp

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- palp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- palp
