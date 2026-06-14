From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sqlit-tui: use pymysql instead of mysql-connector
Date: Sun, 14 Jun 2026 03:29:22 +0000
Message-ID: <531545.c4700578982@nixpkgs.nixlore.dev>
In-Reply-To: <531545@nixpkgs.nixlore.dev>
References: <531545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531545#issuecomment-4700578982
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531545`
Commit: [`bdb2e1aa01509a1109b9889fd583da29bded209c`](https://github.com/NixOS/nixpkgs/commit/bdb2e1aa01509a1109b9889fd583da29bded209c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdb2e1aa01509a1109b9889fd583da29bded209c..pull/531545/head))
Merge: [`efa2a9e500fc9d876375bf269c821a8f27c4b5c3`](https://github.com/NixOS/nixpkgs/commit/efa2a9e500fc9d876375bf269c821a8f27c4b5c3)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27487009136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ji4k2g47ckgl8rz2dkcxf4s8r8izb86g-sqlit-tui-1.4.0-dist \
  /nix/store/lbjyzanpm9cz9mqak9f0ykb2y1gincvz-sqlit-tui-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ksl5pyxsdf5ikd96amg2d3hq6xkiax6h-sqlit-tui-1.4.0 \
  /nix/store/2ppasvxzwck69vwbdq61zk7idana7yjy-sqlit-tui-1.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hnwi73z9n4w49v75b9yaaks6babkcy2v-sqlit-tui-1.4.0 \
  /nix/store/3xw2xcy00lhwkx50l7sz30d0ys54w4nb-sqlit-tui-1.4.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- sqlit-tui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- sqlit-tui

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- sqlit-tui
