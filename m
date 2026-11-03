From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustical: 0.16.7 -> 0.19.1
Date: Tue, 03 Nov 2026 09:33:38 +0000
Message-ID: <581537.c6600101233@nixpkgs.nixlore.dev>
In-Reply-To: <581537@nixpkgs.nixlore.dev>
References: <581537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581537#issuecomment-6600101233
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581537`
Commit: [`61effc74cfc92cae3fe3123890bbb1adbe5259ce`](https://github.com/NixOS/nixpkgs/commit/61effc74cfc92cae3fe3123890bbb1adbe5259ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/61effc74cfc92cae3fe3123890bbb1adbe5259ce..pull/581537/head))
Merge: [`a58d258aad9d23cbf1dcb9163e97f93285f8d45b`](https://github.com/NixOS/nixpkgs/commit/a58d258aad9d23cbf1dcb9163e97f93285f8d45b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41609149767/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6wfabak6m19xcd34qmgxfnkzffj0589-rustical-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/clmcy39xijlkcqjayf7097j4mxq73l5d-rustical-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7a4yadf0gzxq6vq3g9c59iss9w9lzi3z-rustical-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rustical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rustical

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rustical
