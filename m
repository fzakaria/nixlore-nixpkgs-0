From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avbroot: 3.37.0 -> 3.37.1
Date: Tue, 03 Nov 2026 04:13:48 +0000
Message-ID: <582471.c6595274980@nixpkgs.nixlore.dev>
In-Reply-To: <582471@nixpkgs.nixlore.dev>
References: <582471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582471#issuecomment-6595274980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582471`
Commit: [`8709bc90d013d69a9b41df47389dd0bb2fb0e3b4`](https://github.com/NixOS/nixpkgs/commit/8709bc90d013d69a9b41df47389dd0bb2fb0e3b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8709bc90d013d69a9b41df47389dd0bb2fb0e3b4..pull/582471/head))
Merge: [`b67d7a70a88aa6d91276e2ac32fe9068b60de7d3`](https://github.com/NixOS/nixpkgs/commit/b67d7a70a88aa6d91276e2ac32fe9068b60de7d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575723705/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53k00x0c01dbg6szv0dzvg25y4qqbk6f-avbroot-3.37.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34ry5gi3x8ynx93mpadvah72k79kd0zv-avbroot-3.37.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6jxzr1lxn0rdw3dcs6bnip4p9frmfvy3-avbroot-3.37.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avbroot

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avbroot

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avbroot
