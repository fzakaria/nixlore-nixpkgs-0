From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc622Bootstrap: init at 6.2.2
Date: Sat, 21 Nov 2026 03:41:42 +0000
Message-ID: <591060.c7056773920@nixpkgs.nixlore.dev>
In-Reply-To: <591060@nixpkgs.nixlore.dev>
References: <591060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591060#issuecomment-7056773920
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591060`
Commit: [`30d01b1a222279606ad447a7381b0ff6c26edee9`](https://github.com/NixOS/nixpkgs/commit/30d01b1a222279606ad447a7381b0ff6c26edee9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30d01b1a222279606ad447a7381b0ff6c26edee9..pull/591060/head))
Merge: [`78c9c73d68140e42d2b681d8786079d25b3e3d9c`](https://github.com/NixOS/nixpkgs/commit/78c9c73d68140e42d2b681d8786079d25b3e3d9c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44836315522/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w1wx583w5id5l5rcf2lzn5g0jwg74rlr-ghc-6.2.2 \
  /nix/store/6ll1r0qp46c3dhy9ldwr66nz4vzgafjc-microhs-0.16.8.0 \
  /nix/store/pypd7zvf2s5r62mpkxdyz1p7h6cd4c9q-microhs-0.16.8.0-hugs
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aq73xyzx5m77y79d2v6ymx7ci39in63r-microhs-0.16.8.0 \
  /nix/store/mnkwp050w2lszsqda63lxbk6vwgscjmz-microhs-0.16.8.0-hugs
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p319mafqvpygj2502kiidaqdlqwv0xz6-microhs-0.16.8.0-hugs
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- haskell.compiler.microhs_0_15
- haskell.compiler.microhs_0_15_4_0

  :white_check_mark: 3 packages built:

- haskell.compiler.microhs-boot
- microhs (haskell.compiler.microhs)
- haskell.compiler.ghc622Bootstrap

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- haskell.compiler.microhs_0_15
- haskell.compiler.microhs_0_15_4_0

  :white_check_mark: 2 packages built:

- haskell.compiler.microhs-boot
- microhs (haskell.compiler.microhs, haskell.compiler.microhs_0_16)

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- haskell.compiler.microhs_0_15
- haskell.compiler.microhs_0_15_4_0

  :x: 1 package failed to build:

- microhs (haskell.compiler.microhs)

  :white_check_mark: 1 package built:

- haskell.compiler.microhs-boot
