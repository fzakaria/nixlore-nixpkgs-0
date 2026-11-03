From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atheme: 7.2.12-unstable-2026-08-18 -> 7.2.12-unstable-2026-11-10
Date: Tue, 03 Nov 2026 08:48:49 +0000
Message-ID: <581681.c6599270685@nixpkgs.nixlore.dev>
In-Reply-To: <581681@nixpkgs.nixlore.dev>
References: <581681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581681#issuecomment-6599270685
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581681`
Commit: [`522e320cd0eddc6368c423fde5381eaa02cf1a01`](https://github.com/NixOS/nixpkgs/commit/522e320cd0eddc6368c423fde5381eaa02cf1a01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/522e320cd0eddc6368c423fde5381eaa02cf1a01..pull/581681/head))
Merge: [`c95ecbce51bbca82b3c9a405caa13feeb3bc61e5`](https://github.com/NixOS/nixpkgs/commit/c95ecbce51bbca82b3c9a405caa13feeb3bc61e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41604003123/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zw9i351lxa55qb3djdj52zzshrdlghyy-atheme-7.2.12-unstable-2026-10-30
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0ndknqwr8a3ihi8m94im06c3z8iy3v38-atheme-7.2.12-unstable-2026-10-30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lg7mv19z10jir1l5zq4nlnhri4dxdp0z-atheme-7.2.12-unstable-2026-10-30
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atheme

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atheme

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- atheme
