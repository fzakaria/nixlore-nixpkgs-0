From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.16.4 -> 3.17.1
Date: Wed, 11 Nov 2026 00:01:07 +0000
Message-ID: <586176.c6782740395@nixpkgs.nixlore.dev>
In-Reply-To: <586176@nixpkgs.nixlore.dev>
References: <586176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586176#issuecomment-6782740395
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 586176`
Commit: [`1202a90d7c3b315e0dbf4f96adcc8e1b6fb77d26`](https://github.com/NixOS/nixpkgs/commit/1202a90d7c3b315e0dbf4f96adcc8e1b6fb77d26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1202a90d7c3b315e0dbf4f96adcc8e1b6fb77d26..pull/586176/head))
Merge: [`3486af45b8355d903690f4ee266ae3c6a4ea9379`](https://github.com/NixOS/nixpkgs/commit/3486af45b8355d903690f4ee266ae3c6a4ea9379)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/42927420618/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/q8yj4cyz8x30rfa0bm2vpqaqak3xf5l0-hmcl-3.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vs70nx8p6qf20kl7c0z5wccm1i99dzz2-hmcl-3.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/g4bggjm200gpzmgaa9cdhdy62y5kjpzv-hmcl-3.17.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- hmcl
