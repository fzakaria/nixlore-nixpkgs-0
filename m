From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: 1.24.0 -> 1.26.0
Date: Fri, 30 Oct 2026 08:34:15 +0000
Message-ID: <579833.c6518585777@nixpkgs.nixlore.dev>
In-Reply-To: <579833@nixpkgs.nixlore.dev>
References: <579833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579833#issuecomment-6518585777
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579833`
Commit: [`21ee81e886cdb32985b280b6b575504e7097b146`](https://github.com/NixOS/nixpkgs/commit/21ee81e886cdb32985b280b6b575504e7097b146) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21ee81e886cdb32985b280b6b575504e7097b146..pull/579833/head))
Merge: [`0e2450cf9c00d5d8bcbc5b8506dc8541e274e86e`](https://github.com/NixOS/nixpkgs/commit/0e2450cf9c00d5d8bcbc5b8506dc8541e274e86e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41024266609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9s17j78h6yvw6wvdjf6hrvkjj32rbr1c-esphome-device-builder-1.26.0-dist \
  /nix/store/l3c9vckj9ia2q7d1xhq1ck5fvxvq5dv2-esphome-device-builder-1.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kllszy2d9wg4clgz373n6h675w3b5jnk-esphome-device-builder-1.26.0 \
  /nix/store/dcb236ks9i31ns2lpliggd5n5f4xacv9-esphome-device-builder-1.26.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lx4mshgl2sn21zwj26wxlxh44dbidl0y-esphome-device-builder-1.26.0-dist \
  /nix/store/4b4c4fspichfiacqakvpv3r1p6vp3i8s-esphome-device-builder-1.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- esphome-device-builder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- esphome-device-builder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- esphome-device-builder
