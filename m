From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geteduroam: 0.15 -> 0.16
Date: Tue, 03 Nov 2026 05:47:06 +0000
Message-ID: <581136.c6596467101@nixpkgs.nixlore.dev>
In-Reply-To: <581136@nixpkgs.nixlore.dev>
References: <581136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581136#issuecomment-6596467101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581136`
Commit: [`3425be3c9c738375e4bf4266a29b65e8a81d3bc2`](https://github.com/NixOS/nixpkgs/commit/3425be3c9c738375e4bf4266a29b65e8a81d3bc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3425be3c9c738375e4bf4266a29b65e8a81d3bc2..pull/581136/head))
Merge: [`2fb0fff3f8be9146d3776521009a34092d22201b`](https://github.com/NixOS/nixpkgs/commit/2fb0fff3f8be9146d3776521009a34092d22201b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41585518281/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/62f0li52n9nlbpj6y96n50qkblcmssna-geteduroam-cli-0.16 \
  /nix/store/hbd0hn155s4d6bhri44pxr49xgai66zc-geteduroam-0.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/avkl2mgggva5z50lm5q2dvc96abanszj-geteduroam-cli-0.16 \
  /nix/store/szdglc138dpfi1b6daawrb457467k082-geteduroam-0.16
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- geteduroam-cli
- geteduroam

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- geteduroam-cli
- geteduroam
