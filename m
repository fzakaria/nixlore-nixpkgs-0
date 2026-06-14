From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyenvisalink: 4.9 -> 4.10
Date: Sun, 14 Jun 2026 13:16:32 +0000
Message-ID: <531651.c4701864587@nixpkgs.nixlore.dev>
In-Reply-To: <531651@nixpkgs.nixlore.dev>
References: <531651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531651#issuecomment-4701864587
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531651`
Commit: [`d3c0c359910d5ce910111f68292c98c4a41821f9`](https://github.com/NixOS/nixpkgs/commit/d3c0c359910d5ce910111f68292c98c4a41821f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3c0c359910d5ce910111f68292c98c4a41821f9..pull/531651/head))
Merge: [`6e525c479f9309677a160624ed5866addc9781f8`](https://github.com/NixOS/nixpkgs/commit/6e525c479f9309677a160624ed5866addc9781f8)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27499887766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ib7iylqff71xmll8qhaz4r9xy4x0xbzy-python3.14-pyenvisalink-4.10 \
  /nix/store/q3s9ybn30d49511avbasazrjjw173xqc-python3.13-pyenvisalink-4.10-dist \
  /nix/store/171yv0kxbgfmy7aprqqk61zbfvfyc00m-python3.13-pyenvisalink-4.10 \
  /nix/store/6rl4mnm1z161v9i9gcg6sl85nwhn779d-python3.14-pyenvisalink-4.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1cs84yd37kihnkdglpj1rkrghh5xv9nn-python3.13-pyenvisalink-4.10-dist \
  /nix/store/ywgdciaciyar2ypkm1qkmwdybaayzh8i-python3.13-pyenvisalink-4.10 \
  /nix/store/bi00zmr9di6d7cr77ylc6dvy723rg7zb-python3.14-pyenvisalink-4.10-dist \
  /nix/store/ypvvc73b58brrwjkcsmppirj2a4q883v-python3.14-pyenvisalink-4.10
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/njawxdwn67ydfspjinrrhb3723bi0d1a-python3.14-pyenvisalink-4.10 \
  /nix/store/qcji94nnhy93rkdxzprjw42w6vg5nyih-python3.13-pyenvisalink-4.10-dist \
  /nix/store/zpga0f2pmlwvgfs8g17h5rz3zxq9r27a-python3.14-pyenvisalink-4.10-dist \
  /nix/store/ghfvbkfvfkjfi6xhw5v281cvjcidqlmz-python3.13-pyenvisalink-4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z055pi0p67f34rz3xaip2grnkkr6c5gg-python3.14-pyenvisalink-4.10-dist \
  /nix/store/y10f41hzrl0xxl3cq9zc2qg2i8wcxsxy-python3.13-pyenvisalink-4.10 \
  /nix/store/rbh4d9xk4vc5b4sb2rcnb473mgk5qdgn-python3.13-pyenvisalink-4.10-dist \
  /nix/store/k4fxnjwxnyzywljk7yjkkfj20aww7apd-python3.14-pyenvisalink-4.10
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.pyenvisalink
- python314Packages.pyenvisalink

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.pyenvisalink
- python314Packages.pyenvisalink

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyenvisalink
- python314Packages.pyenvisalink

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyenvisalink
- python314Packages.pyenvisalink
