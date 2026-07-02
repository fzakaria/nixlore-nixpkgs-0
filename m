From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oci-cli: 3.88.0 -> 3.89.0
Date: Thu, 02 Jul 2026 06:43:01 +0000
Message-ID: <537686.c4862917402@nixpkgs.nixlore.dev>
In-Reply-To: <537686@nixpkgs.nixlore.dev>
References: <537686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537686#issuecomment-4862917402
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 537686`
Commit: [`442eebc35442b201e742217c1d81c86c50a76769`](https://github.com/NixOS/nixpkgs/commit/442eebc35442b201e742217c1d81c86c50a76769) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/442eebc35442b201e742217c1d81c86c50a76769..pull/537686/head))
Merge: [`8496881798ce208ace0f454d21528b6ee0705e59`](https://github.com/NixOS/nixpkgs/commit/8496881798ce208ace0f454d21528b6ee0705e59)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28570052295/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/7yi4ma1cfdnm3gvpgkzdcck85yp6kf9j-oci-cli-3.89.0-dist \
  /nix/store/3ax9jf4n7frlc0gfxv1va3x97jhhx6pf-oci-cli-3.89.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d9m69cb4c4935s5s0qkd6qzxf8b6q3gy-oci-cli-3.89.0-dist \
  /nix/store/rr8x96rmk37k4qrp9s86b9pfgrrnk4kq-oci-cli-3.89.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/42hsj5sdm2yr0npdbs0hppxxr2pmydpd-oci-cli-3.89.0-dist \
  /nix/store/pc6zbi2f5r47rvlbpd9ri95y1gg3ymnv-oci-cli-3.89.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5zmigbcpj61zdhy1214p56wvgba5a9hk-oci-cli-3.89.0-dist \
  /nix/store/xm5a0vj42w4hz940va5nnnaafvhxzjvl-oci-cli-3.89.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- oci-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- oci-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oci-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oci-cli
