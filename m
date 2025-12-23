From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: fix compatibility with extendMkDerivation-based fetchers
Date: Tue, 23 Dec 2025 15:30:47 +0000
Message-ID: <470230.c3687049225@nixpkgs.nixlore.dev>
In-Reply-To: <470230@nixpkgs.nixlore.dev>
References: <470230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470230#issuecomment-3687049225
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470230`
Commit: [`030e2797323d4f24d335be2c659ec3c1376e4f63`](https://github.com/NixOS/nixpkgs/commit/030e2797323d4f24d335be2c659ec3c1376e4f63) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/030e2797323d4f24d335be2c659ec3c1376e4f63..pull/470230/head))
Merge: [`4c6d09511fa258125bee36009a4cda78e399fa47`](https://github.com/NixOS/nixpkgs/commit/4c6d09511fa258125bee36009a4cda78e399fa47)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20464688225

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470230-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c49wc8029wrv979vy7kc1c1ijghx4nlb-nim_lk-20250309 \
  /nix/store/r97f83y6xr4ji435b4x7kfb459l4rw3p-nix-prefetch-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470230-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zqad0qny1p6jm6l8vcan7ylb6y1ch2yc-nim_lk-20250309 \
  /nix/store/bm2f2yf58klndr2jkqlh2yl8vylp5kfp-nix-prefetch-0.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470230-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ibkcyq0mlpnrbvbcy5zkm6d81h4qmnri-nim_lk-20250309 \
  /nix/store/0hi5f22him29vhcr2i87s3q2iyb9j8k8-nix-prefetch-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470230-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rlm55c10yxmkbxiwqwf3k792jrysw25x-nim_lk-20250309 \
  /nix/store/dncixpn8labrbs1k3wy5xvbxfzk94ihz-nix-prefetch-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nim_lk
- nix-prefetch

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nim_lk
- nix-prefetch

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nim_lk
- nix-prefetch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- nim_lk
- nix-prefetch
