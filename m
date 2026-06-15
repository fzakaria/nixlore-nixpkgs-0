From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.paddlex: 3.6.1 -> 3.7.1, python3Packages.paddleocr: 3.6.1 -> 3.7.1
Date: Mon, 15 Jun 2026 04:21:53 +0000
Message-ID: <531867.c4704532668@nixpkgs.nixlore.dev>
In-Reply-To: <531867@nixpkgs.nixlore.dev>
References: <531867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531867#issuecomment-4704532668
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531867`
Commit: [`c5b2a68bf8cce549afd5d9fe24d399c735aa443f`](https://github.com/NixOS/nixpkgs/commit/c5b2a68bf8cce549afd5d9fe24d399c735aa443f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5b2a68bf8cce549afd5d9fe24d399c735aa443f..pull/531867/head))
Merge: [`97ed129c8252b0fce4c91d296edb90ecebb27a08`](https://github.com/NixOS/nixpkgs/commit/97ed129c8252b0fce4c91d296edb90ecebb27a08)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27523351378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/prwdfrxdhb6ng7a1gs4x3gfxxjc1ni73-python3.13-paddleocr-3.7.0-dist \
  /nix/store/d95ipa051mi1dnxkh25ljbziv0hqvmmd-python3.14-paddlex-3.7.1 \
  /nix/store/wy8bz6gnz3v7h8b26q4kxxxb7sf8c4xa-python3.13-paddleocr-3.7.0 \
  /nix/store/h7gzfrkz07pz8aw51y85cw49fl2fmcld-python3.13-paddlex-3.7.1-dist \
  /nix/store/fcn5m397d8zf8p2bfzcmb0z56vi2sfvd-python3.13-paddlex-3.7.1 \
  /nix/store/bjv6bpjb4xf4sv5s681ykxp4hy9lf5y4-python3.14-paddlex-3.7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ayr0jbfhqd70c940fj6c0kh0zmd5k0sz-python3.14-paddlex-3.7.1 \
  /nix/store/d0ymmpwbr04m6yjbi5hd335h1w6z56f8-python3.13-paddlex-3.7.1-dist \
  /nix/store/c8gwyiykmgfbbhndh5v36bdnww13xjj0-python3.13-paddlex-3.7.1 \
  /nix/store/7079z6xz5lpx6wpppjgy2hb357y50ccg-python3.14-paddlex-3.7.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6s134yhcjgc0y6ciyjgnlgccvgcqsrg7-python3.13-paddlex-3.7.1 \
  /nix/store/5v4dn0bydvan4wjz5liay78dw8w92xcp-python3.14-paddlex-3.7.1 \
  /nix/store/8vgrswsmpi550w5x6krx5jh9jfq7pkxw-python3.13-paddlex-3.7.1-dist \
  /nix/store/0bx410q9kc4nj2mgbh5yzmdhnc83m3wm-python3.14-paddlex-3.7.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r671nxv8vbkgg0l8kxpnids82x602mb1-python3.13-paddlex-3.7.1-dist \
  /nix/store/ndp2hvk6z8vn5li9vq2sb1qrn38wgmgz-python3.13-paddleocr-3.7.0-dist \
  /nix/store/ylvi6dbhr69rghl8936as543ii44zccd-python3.14-paddlex-3.7.1 \
  /nix/store/wafj1x31q89r3nlnr32930ap2h7xj0r5-python3.13-paddlex-3.7.1 \
  /nix/store/6w6a3gw3zwwaf3p6fc263q9jd8z7p2ap-python3.13-paddleocr-3.7.0 \
  /nix/store/k6ax9x6ywi8i3a602v1n7q5kmd45hccc-python3.14-paddlex-3.7.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.paddleocr
- python313Packages.paddlex
- python314Packages.paddlex

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.paddlex
- python314Packages.paddlex

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.paddlex
- python314Packages.paddlex

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.paddleocr
- python313Packages.paddlex
- python314Packages.paddlex
