From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zensical: 0.0.45 -> 0.0.46
Date: Fri, 26 Jun 2026 15:36:40 +0000
Message-ID: <535681.c4811044614@nixpkgs.nixlore.dev>
In-Reply-To: <535681@nixpkgs.nixlore.dev>
References: <535681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535681#issuecomment-4811044614
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535681`
Commit: [`aca2f9b4d78c81d02e010dae470bf8cc0d35a789`](https://github.com/NixOS/nixpkgs/commit/aca2f9b4d78c81d02e010dae470bf8cc0d35a789) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aca2f9b4d78c81d02e010dae470bf8cc0d35a789..pull/535681/head))
Merge: [`7faea4417b18859c331e4372a5960dea77adfa2b`](https://github.com/NixOS/nixpkgs/commit/7faea4417b18859c331e4372a5960dea77adfa2b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28246459436/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2ycgp7lgs0i52rwz2f23x88njdanwxwy-zensical-0.0.46 \
  /nix/store/3d028w0plsx6vyi496s4gplqgs102q62-zensical-0.0.46-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hcbr3qpd86x6pvzd95zmvq7gsqb7rddz-zensical-0.0.46-dist \
  /nix/store/zjifn25m7z7c63fg5ff213gwhvr6n7wd-zensical-0.0.46
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ziizrpfh5f47b5xdcwsyrxa60w1nar4p-zensical-0.0.46 \
  /nix/store/8sbig8wiss9n5k7qhzk8r0zfygslabpi-zensical-0.0.46-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4mw1w8bgpjlkkvscjcxljqvh88n2pbmv-zensical-0.0.46-dist \
  /nix/store/m5l0mgrzadm8cyz7858ab1l3hikg35hr-zensical-0.0.46
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zensical

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zensical

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zensical

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zensical
