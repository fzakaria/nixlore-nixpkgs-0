From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ggml-python: 0.0.42 -> 0.0.44
Date: Sat, 27 Jun 2026 01:50:48 +0000
Message-ID: <535879.c4814626780@nixpkgs.nixlore.dev>
In-Reply-To: <535879@nixpkgs.nixlore.dev>
References: <535879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535879#issuecomment-4814626780
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535879`
Commit: [`733579e7f0653bbcc3fd1fb13d86663eca7d9e16`](https://github.com/NixOS/nixpkgs/commit/733579e7f0653bbcc3fd1fb13d86663eca7d9e16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/733579e7f0653bbcc3fd1fb13d86663eca7d9e16..pull/535879/head))
Merge: [`13f8138e0be4f06e580a2b862863acf9c97c6074`](https://github.com/NixOS/nixpkgs/commit/13f8138e0be4f06e580a2b862863acf9c97c6074)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28274769387/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yklafqw60q2r11v5nr8fglpr7qh3hgd5-python3.14-ggml-python-0.0.44 \
  /nix/store/4kvwnx528am1nxcwh1hzwqrgsdkzrlkm-python3.13-ggml-python-0.0.44-dist \
  /nix/store/dhl0sjnip7jnx41wxkr23jhp2ma3nsaq-python3.13-ggml-python-0.0.44 \
  /nix/store/1riq04j1awkr9rg9kirwsbsdygd5w3ky-python3.14-ggml-python-0.0.44-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4xyqsa4bhrj11rz28q3qizhdm7l46znq-python3.14-ggml-python-0.0.44-dist \
  /nix/store/qqg440g9q0d9gkfqhz9c55mw7ivmfcn2-python3.13-ggml-python-0.0.44-dist \
  /nix/store/j2dwrpjjjp7yp2q00kb4qipaf39pzm7i-python3.14-ggml-python-0.0.44 \
  /nix/store/a719r25ria7m7pvzp2b3vaik6vyw21rz-python3.13-ggml-python-0.0.44
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zplgn67jy4480dfnb9sbvfj97ql13kzc-python3.14-ggml-python-0.0.44-dist \
  /nix/store/1ramz0mq34klvxzbsz6d3i5767ink1lb-python3.14-ggml-python-0.0.44 \
  /nix/store/gy7w4pmxg101bjirg3ldygr5c4a8bz37-python3.13-ggml-python-0.0.44 \
  /nix/store/vlv9aq25pf98z9s1chp2d29ipdqlc0lf-python3.13-ggml-python-0.0.44-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rswyjq3kihn8fb066zwd2n1nlb43wqkz-python3.14-ggml-python-0.0.44-dist \
  /nix/store/xs92jr53vm790nyrgnm2cg7y196mb7zg-python3.13-ggml-python-0.0.44 \
  /nix/store/i7w65wiwxra4yl20spvz9ddcvpbkclkc-python3.14-ggml-python-0.0.44 \
  /nix/store/npxi12h73l8727rkf2dfrm0al34c7gq9-python3.13-ggml-python-0.0.44-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.ggml-python
- python314Packages.ggml-python

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.ggml-python
- python314Packages.ggml-python

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.ggml-python
- python314Packages.ggml-python

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.ggml-python
- python314Packages.ggml-python
