From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalp: 0-unstable-2024-08-28 -> 0-unstable-2026-06-29
Date: Mon, 06 Jul 2026 11:35:48 +0000
Message-ID: <538472.c4892316001@nixpkgs.nixlore.dev>
In-Reply-To: <538472@nixpkgs.nixlore.dev>
References: <538472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538472#issuecomment-4892316001
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 538472`
Commit: [`3602c01cc133c9016549b987fc48a39b87fb066b`](https://github.com/NixOS/nixpkgs/commit/3602c01cc133c9016549b987fc48a39b87fb066b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3602c01cc133c9016549b987fc48a39b87fb066b..pull/538472/head))
Merge: [`622a084a969040ca125836b12e7015d7dff17200`](https://github.com/NixOS/nixpkgs/commit/622a084a969040ca125836b12e7015d7dff17200)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/28788177694/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/fas82365xp3yfqnssm0kl1krxv63y4ij-pagsuite-1.80-unstable-2025-05-03 \
  /nix/store/f4pj1fbzc9wmqsyymm38zslnzhzqvhab-scalp-0-unstable-2026-06-29 \
  /nix/store/yrryyqdvf259zipqy2z2z23yxi0j14ks-flopoco-4.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/g0npmb72f3qbm1w8va32kj9y2za90pvp-pagsuite-1.80-unstable-2025-05-03 \
  /nix/store/1ysifixnp6bd7gmzmkmiib2yadsih6aa-scalp-0-unstable-2026-06-29 \
  /nix/store/xiis7vaswkc39r7ki2fjj8ibqsmn2grz-flopoco-4.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/h3sr2yh7k0madg9wv0gzj2iybbbzqvf1-flopoco-4.1.3 \
  /nix/store/3ip86f01nnjqkf8dbmrhm9l2gpqgqpi6-scalp-0-unstable-2026-06-29 \
  /nix/store/9vlsdhq9x7gn5csqzlz3khcrm3lcgpfs-pagsuite-1.80-unstable-2025-05-03
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- flopoco
- pagsuite
- scalp

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- flopoco
- pagsuite
- scalp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- flopoco
- pagsuite
- scalp
