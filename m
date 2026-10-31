From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.biotk: 0.3 -> 0.4
Date: Sat, 31 Oct 2026 12:13:56 +0000
Message-ID: <495285.c6543220177@nixpkgs.nixlore.dev>
In-Reply-To: <495285@nixpkgs.nixlore.dev>
References: <495285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495285#issuecomment-6543220177
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 495285 --eval local`
Commit: [`9414d6ed9b4120a527c3a180f2ad72e4d70d79a6`](https://github.com/NixOS/nixpkgs/commit/9414d6ed9b4120a527c3a180f2ad72e4d70d79a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9414d6ed9b4120a527c3a180f2ad72e4d70d79a6..pull/495285/head))
Merge: [`54cd883336bb45c7ea0bfa7b344d4abaf5f8c0e8`](https://github.com/NixOS/nixpkgs/commit/54cd883336bb45c7ea0bfa7b344d4abaf5f8c0e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41196102316/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60hai3ndvzihfsb1ddb5h5yc7f4h7wg4-ocaml5.5.1-biotk-0.4 \
  /nix/store/rk4p919539fyjn8l12l1n1z2gbpkbgrp-ocaml5.5.1-phylogenetics-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nlmrvfxh9bvibg95fxdl0hd0v3030kdi-ocaml5.5.1-phylogenetics-0.3.0 \
  /nix/store/lywaq3c6sp6nbridxz5llq4kypqd2a1a-ocaml5.5.1-biotk-0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gh4vvlnn61z4fqrbp11z93489q2p2nvr-ocaml5.5.1-biotk-0.4 \
  /nix/store/7pmk9zy3izh8jzfcwgfishgyxnw68d1n-ocaml5.5.1-phylogenetics-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.biotk (ocamlPackages_latest.biotk)
- ocamlPackages.phylogenetics (ocamlPackages_latest.phylogenetics)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.biotk (ocamlPackages_latest.biotk)
- ocamlPackages.phylogenetics (ocamlPackages_latest.phylogenetics)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.biotk (ocamlPackages_latest.biotk)
- ocamlPackages.phylogenetics (ocamlPackages_latest.phylogenetics)
