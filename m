From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediainfo-gui: 25.07 -> 26.05
Date: Tue, 07 Jul 2026 03:10:18 +0000
Message-ID: <539113.c4899738577@nixpkgs.nixlore.dev>
In-Reply-To: <539113@nixpkgs.nixlore.dev>
References: <539113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539113#issuecomment-4899738577
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 539113`
Commit: [`684cb358090a5e3d3ad7b89669ca745e2420805f`](https://github.com/NixOS/nixpkgs/commit/684cb358090a5e3d3ad7b89669ca745e2420805f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/684cb358090a5e3d3ad7b89669ca745e2420805f..pull/539113/head))
Merge: [`4cd62e9863a5cdc4fd99871396c59676f3705b19`](https://github.com/NixOS/nixpkgs/commit/4cd62e9863a5cdc4fd99871396c59676f3705b19)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28838550852/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rfg2mdrbyzzr9c364863kfb1wpgk9h1s-mediainfo-gui-26.05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pc25w68pqf8hp72pa7002vdddwx6jqbx-mediainfo-gui-26.05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zhfc6gfba4dgljw659b81znc05yrzsi4-mediainfo-gui-26.05
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mediainfo-gui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mediainfo-gui

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mediainfo-gui
