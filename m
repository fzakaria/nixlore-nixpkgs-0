From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusd: 3.3.1 -> 3.4.0
Date: Tue, 03 Nov 2026 11:36:21 +0000
Message-ID: <581009.c6602766504@nixpkgs.nixlore.dev>
In-Reply-To: <581009@nixpkgs.nixlore.dev>
References: <581009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581009#issuecomment-6602766504
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581009`
Commit: [`5dc7fe599b1123eec1bafda2b4d7f7113997952c`](https://github.com/NixOS/nixpkgs/commit/5dc7fe599b1123eec1bafda2b4d7f7113997952c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dc7fe599b1123eec1bafda2b4d7f7113997952c..pull/581009/head))
Merge: [`dba3e0d15af1aa88d954ada39f9ee3de513cd7b3`](https://github.com/NixOS/nixpkgs/commit/dba3e0d15af1aa88d954ada39f9ee3de513cd7b3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41627287949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nndciypjj8n25x559lwk0qxmzhwrkcxw-nexusd-3.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zx0xmzxvxd3xnvgy06csz36dgk6a3rlh-nexusd-3.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mcn757aw8x7sa6nbdhahi29lrwi5hrh-nexusd-3.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nexusd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nexusd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nexusd
