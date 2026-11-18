From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cadical: 3.0.1 -> 3.1.0
Date: Wed, 18 Nov 2026 21:07:01 +0000
Message-ID: <589712.c6991652690@nixpkgs.nixlore.dev>
In-Reply-To: <589712@nixpkgs.nixlore.dev>
References: <589712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589712#issuecomment-6991652690
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589712`
Commit: [`950b3937a9a2a7823fac3d3ca7ae5b59a3ea955d`](https://github.com/NixOS/nixpkgs/commit/950b3937a9a2a7823fac3d3ca7ae5b59a3ea955d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/950b3937a9a2a7823fac3d3ca7ae5b59a3ea955d..pull/589712/head))
Merge: [`048066bc75feb80f78e2b75f21c1bcdac3de35bd`](https://github.com/NixOS/nixpkgs/commit/048066bc75feb80f78e2b75f21c1bcdac3de35bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44397020275/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5jhkvbsgzh20w5ab8mh6yrrab42hlpz-cadical-3.1.0 \
  /nix/store/wkcj2dki0ppzvpy4lf29r1qzmlr8y878-cadical-3.1.0-lib \
  /nix/store/7l9n5vx72sa7zakv5bpaanm92r3yxilr-cadical-3.1.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zbf08l4f73q6zshsd7xsxdlb068b4z0p-cadical-3.1.0 \
  /nix/store/b89g0h8cc0vr7micbyy4b9sz09m03xqf-cadical-3.1.0-dev \
  /nix/store/r35p1i9id5ycshrvb1ii0bgawihhydi6-cadical-3.1.0-lib
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cadical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cadical

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cadical
