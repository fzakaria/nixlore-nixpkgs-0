From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.csv2md: 1.6.0 -> 1.7.1
Date: Mon, 22 Jun 2026 01:03:12 +0000
Message-ID: <534093.c4763887370@nixpkgs.nixlore.dev>
In-Reply-To: <534093@nixpkgs.nixlore.dev>
References: <534093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534093#issuecomment-4763887370
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534093`
Commit: [`314584caefb4391eb1ae5c47393d55b05b04691d`](https://github.com/NixOS/nixpkgs/commit/314584caefb4391eb1ae5c47393d55b05b04691d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/314584caefb4391eb1ae5c47393d55b05b04691d..pull/534093/head))
Merge: [`6df96b74c04a5d5acf45c5f6fe2d22b3cd6b40ca`](https://github.com/NixOS/nixpkgs/commit/6df96b74c04a5d5acf45c5f6fe2d22b3cd6b40ca)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27923224480/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cxh9m6f9qjvyb24326krqvf4h1gfggkc-python3.13-csv2md-1.7.1-dist \
  /nix/store/wfyhqmngsk156kvxdc328hk40h0grh2v-python3.14-csv2md-1.7.1-dist \
  /nix/store/ygwbdr02ikpx2zyl44g4a5kkdxljjvd0-python3.13-csv2md-1.7.1 \
  /nix/store/c8imr8d8jhj4ia9f8v8na82jhcxc6d4r-python3.14-csv2md-1.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yxk6lgnsgznkg7mrqx1qra7cp0vlyf7c-python3.13-csv2md-1.7.1 \
  /nix/store/37qzv4c9l8psg6s8qcwyik5dl7m9jjm9-python3.13-csv2md-1.7.1-dist \
  /nix/store/pkgx130pqw9f4dajyynj8gjd74b34v07-python3.14-csv2md-1.7.1 \
  /nix/store/2j10vvd54mxidzip90cay30ai7scrb7q-python3.14-csv2md-1.7.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kmrhj3snvd0pxpwpaap3zrl6fh04016b-python3.14-csv2md-1.7.1-dist \
  /nix/store/pz07k5qqr30gwk6cyiqxmkjaingjy7a8-python3.14-csv2md-1.7.1 \
  /nix/store/hfl6sd88sa2q1k6ndp8c1cibmz5ypnxd-python3.13-csv2md-1.7.1 \
  /nix/store/grnrnwzkl3080w9m0b61q83iwncjl44a-python3.13-csv2md-1.7.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9bqzc5w074a4a8r485jrkrm8n5glsrfy-python3.14-csv2md-1.7.1 \
  /nix/store/hl831444hxwkn5z16b9m0gd4vfjmnan6-python3.13-csv2md-1.7.1 \
  /nix/store/phmf2f5rxy4rqdy6liqnksw38xl4160n-python3.14-csv2md-1.7.1-dist \
  /nix/store/wvqrj85zx4l25xf04gkra83zm7ydkjpj-python3.13-csv2md-1.7.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- csv2md (python313Packages.csv2md)
- python314Packages.csv2md

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- csv2md (python313Packages.csv2md)
- python314Packages.csv2md

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- csv2md (python313Packages.csv2md)
- python314Packages.csv2md

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- csv2md (python313Packages.csv2md)
- python314Packages.csv2md
