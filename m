From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_textsearch: 1.4.0 -> 1.5.1
Date: Tue, 20 Oct 2026 16:10:58 +0000
Message-ID: <572704.c6295449940@nixpkgs.nixlore.dev>
In-Reply-To: <572704@nixpkgs.nixlore.dev>
References: <572704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572704#issuecomment-6295449940
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572704`
Commit: [`f6eb5c01de75f11579e9ac7d65e3f3d9245565cd`](https://github.com/NixOS/nixpkgs/commit/f6eb5c01de75f11579e9ac7d65e3f3d9245565cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6eb5c01de75f11579e9ac7d65e3f3d9245565cd..pull/572704/head))
Merge: [`2f08d91070caefea17e59a5c73358030400a3343`](https://github.com/NixOS/nixpkgs/commit/2f08d91070caefea17e59a5c73358030400a3343)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39454226353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gdmgq7qq9ljvgl2734fmic5m9r6lr3x-pg_textsearch-1.5.1 \
  /nix/store/9fnqq7yvx2wiz2avcqli75pxlb3mzhss-pg_textsearch-1.5.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5kxzc2jh2s0q4pj69i3y9dihkbx3xpk-pg_textsearch-1.5.1 \
  /nix/store/dys3z23wn25mi5q9ijsz0wd6xcx48j93-pg_textsearch-1.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gk4aza1si9hjg2dsam8awb1kybsk7da5-pg_textsearch-1.5.1 \
  /nix/store/43amw90ycsr3hr2b7xl3f30p35q1qbj2-pg_textsearch-1.5.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresql17Packages.pg_textsearch
- postgresqlPackages.pg_textsearch (postgresql18Packages.pg_textsearch)

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresqlPackages.pg_textsearch (postgresql18Packages.pg_textsearch)
- postgresql17Packages.pg_textsearch

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- postgresql19Packages.pg_textsearch

  :white_check_mark: 2 packages built:

- postgresql17Packages.pg_textsearch
- postgresqlPackages.pg_textsearch (postgresql18Packages.pg_textsearch)
