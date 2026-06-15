From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlex: 3.6.1 -> 3.7.1
Date: Mon, 15 Jun 2026 00:11:03 +0000
Message-ID: <531814.c4703525144@nixpkgs.nixlore.dev>
In-Reply-To: <531814@nixpkgs.nixlore.dev>
References: <531814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531814#issuecomment-4703525144
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531814`
Commit: [`eff316c84d19fa0f7e8d11b956b872c6e6c31a50`](https://github.com/NixOS/nixpkgs/commit/eff316c84d19fa0f7e8d11b956b872c6e6c31a50) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eff316c84d19fa0f7e8d11b956b872c6e6c31a50..pull/531814/head))
Merge: [`fec7a4bb008034159c302503d6b0f5dd0976ab93`](https://github.com/NixOS/nixpkgs/commit/fec7a4bb008034159c302503d6b0f5dd0976ab93)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27516177991/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d95ipa051mi1dnxkh25ljbziv0hqvmmd-python3.14-paddlex-3.7.1 \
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
  /nix/store/ylvi6dbhr69rghl8936as543ii44zccd-python3.14-paddlex-3.7.1 \
  /nix/store/wafj1x31q89r3nlnr32930ap2h7xj0r5-python3.13-paddlex-3.7.1 \
  /nix/store/k6ax9x6ywi8i3a602v1n7q5kmd45hccc-python3.14-paddlex-3.7.1-dist
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- python313Packages.paddleocr
:white_check_mark: 2 packages built:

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
:x: 1 package failed to build:

- python313Packages.paddleocr
:white_check_mark: 2 packages built:

- python313Packages.paddlex
- python314Packages.paddlex
