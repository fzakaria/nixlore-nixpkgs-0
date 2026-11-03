From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: 0.5.7 -> 0.5.8
Date: Tue, 03 Nov 2026 07:14:37 +0000
Message-ID: <582067.c6597719807@nixpkgs.nixlore.dev>
In-Reply-To: <582067@nixpkgs.nixlore.dev>
References: <582067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582067#issuecomment-6597719807
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582067`
Commit: [`aa9172c99595ba588ee9fc577681a83f35ad89fc`](https://github.com/NixOS/nixpkgs/commit/aa9172c99595ba588ee9fc577681a83f35ad89fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa9172c99595ba588ee9fc577681a83f35ad89fc..pull/582067/head))
Merge: [`5c0c7e6f86dd9d05d0bb2d601cf2a927081d2ff0`](https://github.com/NixOS/nixpkgs/commit/5c0c7e6f86dd9d05d0bb2d601cf2a927081d2ff0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41591318872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lkn420hk87v7grvanxks6cmx5n23q8ky-veilid-0.5.8-dev \
  /nix/store/b5bj31bp8ai7w6malp4sy0aippik09z5-veilid-0.5.8-lib \
  /nix/store/bd32xbvnhx7wfpfzzmkdgph8dj1lz3n1-veilid-0.5.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6dlngxvdyy8ak2d7kkylil4apxbabyh-veilid-0.5.8-lib \
  /nix/store/19m08j9zh2rsz4qayl527iddw7cn77xn-veilid-0.5.8 \
  /nix/store/r83prb9ahz9d2rsk25s31vd87jfl0601-veilid-0.5.8-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zlfvrvmjgb4hzrsll54qqn1g14cvkrrn-veilid-0.5.8-lib \
  /nix/store/x2jqmhj2sdjs2h0nm3c7vg3mva0jrrlh-veilid-0.5.8 \
  /nix/store/z2cf7dm7lh28k11hlv69q3xihd5gxvz7-veilid-0.5.8-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- veilid

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- veilid

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- veilid
