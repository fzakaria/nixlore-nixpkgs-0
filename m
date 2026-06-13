From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lxst: fix path to `libpulse.so`
Date: Sat, 13 Jun 2026 16:50:35 +0000
Message-ID: <531397.c4699160935@nixpkgs.nixlore.dev>
In-Reply-To: <531397@nixpkgs.nixlore.dev>
References: <531397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531397#issuecomment-4699160935
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531397`
Commit: [`41368cbc61bd84e648ace2df025a71b4d757e3d1`](https://github.com/NixOS/nixpkgs/commit/41368cbc61bd84e648ace2df025a71b4d757e3d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41368cbc61bd84e648ace2df025a71b4d757e3d1..pull/531397/head))
Merge: [`7e98e97583fa572c5e2d6bbffd9c706d425ca6c4`](https://github.com/NixOS/nixpkgs/commit/7e98e97583fa572c5e2d6bbffd9c706d425ca6c4)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27472722863/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/370n5gwq4cm8llbb5av8rvrgm8ihgyn6-python3.13-lxst-0.4.4 \
  /nix/store/pgiq65wl5xhpsyibnavgl3qf2i9h5m1f-sideband-1.9.6 \
  /nix/store/8r97g3jqnpmhnpcj591vfh1d739mmgrn-python3.14-lxst-0.4.4 \
  /nix/store/q7fp8m2kaxi4720na0f7yxklygdlvm3b-python3.13-lxst-0.4.4-dist \
  /nix/store/9hwnjksf1s44visnmrmj19i3bhjp7zpq-sideband-1.9.6-dist \
  /nix/store/m198igy11jm7cbmnx81vx1jj31s1vdv2-python3.14-lxst-0.4.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ikqn77fc418d91sz0k1qpk0338b6wqnj-sideband-1.9.6 \
  /nix/store/5xrpdcrvqf0mcs6rbfx8j8pj2xjwby0v-python3.13-lxst-0.4.4-dist \
  /nix/store/qyaswy7zn61r65gggqwm4dnl6hd26ff9-python3.14-lxst-0.4.4 \
  /nix/store/hbi4hly2acvs3z9rvbyayv4w8d8z5zy0-sideband-1.9.6-dist \
  /nix/store/k054601v6rzjq8x713xa4b823hghphyn-python3.13-lxst-0.4.4 \
  /nix/store/jm24zlj0vb141mv2qfdbv45b4pnirj82-python3.14-lxst-0.4.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yabbnhyjv8b3mrgif2bbp6hmkm51yv2z-sideband-1.9.6-dist \
  /nix/store/0r066dq58zayb5wncnkb8x9c0vylkxlp-python3.13-lxst-0.4.4-dist \
  /nix/store/d53pxc63fwfi3gk6cvilxwxhmpl7cwwx-sideband-1.9.6 \
  /nix/store/wcy8vjm6w4g0gvrp2idx29acy9lm3nsx-python3.13-lxst-0.4.4 \
  /nix/store/5r09437qwqcm5n3lpiyb8kz7vj0nfv31-python3.14-lxst-0.4.4 \
  /nix/store/qf4spab03kpxinxwj0xyjmvsa7ivzyxj-python3.14-lxst-0.4.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/qzzssbcwib5gndfq6m1zjh42gdjlkrzj-python3.14-lxst-0.4.4 \
  /nix/store/d9xpg3j9kpx51qhkbkygn5g696bmbafc-sideband-1.9.6 \
  /nix/store/9s1q4xp71iayddzazmh4zdzcvw3jk1nb-python3.14-lxst-0.4.4-dist \
  /nix/store/jrq8qh3w5s02ll4f8vpvzx9amdsc0izl-python3.13-lxst-0.4.4-dist \
  /nix/store/jxnqzpasxp50h11rfy9lak7ppi4ilpb4-sideband-1.9.6-dist \
  /nix/store/9mhsrbzzvcd7q2qg0mlx9b3a0v4xnkjq-python3.13-lxst-0.4.4
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.lxst
- python314Packages.lxst
- sideband

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.lxst
- python314Packages.lxst
- sideband

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.lxst
- python314Packages.lxst
- sideband

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.lxst
- python314Packages.lxst
- sideband
