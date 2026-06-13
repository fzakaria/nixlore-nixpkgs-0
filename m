From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyxbe: 1.0.3 -> 1.0.4
Date: Sat, 13 Jun 2026 15:05:26 +0000
Message-ID: <531365.c4698890356@nixpkgs.nixlore.dev>
In-Reply-To: <531365@nixpkgs.nixlore.dev>
References: <531365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531365#issuecomment-4698890356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531365`
Commit: [`b7ffb83264c43f0b6c549afe2b4bc4a6de0530e1`](https://github.com/NixOS/nixpkgs/commit/b7ffb83264c43f0b6c549afe2b4bc4a6de0530e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b7ffb83264c43f0b6c549afe2b4bc4a6de0530e1..pull/531365/head))
Merge: [`1d240b01c2353d4a42395e13d8bcc43940e82e81`](https://github.com/NixOS/nixpkgs/commit/1d240b01c2353d4a42395e13d8bcc43940e82e81)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27470227873/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6jp0064zam3jrqkd7laiwxfdjyg4q4hg-python3.13-pyxbe-1.0.4 \
  /nix/store/dwx2nnlzvr23g7wflmychxkdcv0x22yn-python3.14-pyxbe-1.0.4 \
  /nix/store/jix4p3p6qhc4gpwwgyiabvl4dbsywrsr-python3.13-pyxbe-1.0.4-dist \
  /nix/store/ak7ph7nrs7z43brr5vr3k9r882rcn127-python3.14-pyxbe-1.0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/j57b0qs7y0yqd39i36rmzwq167cv9yak-python3.14-pyxbe-1.0.4 \
  /nix/store/07rb49iiwskiq520baamsj1cchz82p4y-python3.13-pyxbe-1.0.4 \
  /nix/store/g14j5bjmdd0h0kzvfp69v64x2ngx0bcp-python3.13-pyxbe-1.0.4-dist \
  /nix/store/lz4n82lrbc4247xm5bbbq5qinqfyywvs-python3.14-pyxbe-1.0.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1zwyd38905kiwp4j9616ygxwh0pv0357-python3.14-pyxbe-1.0.4 \
  /nix/store/fqbrb05r14bssczl74rj9bad983nxrh0-python3.14-pyxbe-1.0.4-dist \
  /nix/store/ydwgmv9k51axcrfk57r82sma0h8wrrpx-python3.13-pyxbe-1.0.4-dist \
  /nix/store/0085h24ryxknw0bxj5g7siczpy994vr6-python3.13-pyxbe-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r73n7h5h1hp4icz94nym7p9i5r7clxzx-python3.13-pyxbe-1.0.4-dist \
  /nix/store/biisj8fvmabji60shi4kaw20kchjv62y-python3.13-pyxbe-1.0.4 \
  /nix/store/cxammi5l9aa23k4d5cizc2yjs0qkr860-python3.14-pyxbe-1.0.4-dist \
  /nix/store/28k51nivpphc8zw9hwfa01jbb7s17mv0-python3.14-pyxbe-1.0.4
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.pyxbe
- python314Packages.pyxbe

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.pyxbe
- python314Packages.pyxbe

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyxbe
- python314Packages.pyxbe

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pyxbe
- python314Packages.pyxbe
