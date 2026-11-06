From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl9Packages.yajl-tcl: 1.8.1 -> 1.9.0
Date: Fri, 06 Nov 2026 03:01:34 +0000
Message-ID: <583228.c6675684067@nixpkgs.nixlore.dev>
In-Reply-To: <583228@nixpkgs.nixlore.dev>
References: <583228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583228#issuecomment-6675684067
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583228`
Commit: [`151a01ce5fec3b22c7a8a0818f0c6ef3d04911ad`](https://github.com/NixOS/nixpkgs/commit/151a01ce5fec3b22c7a8a0818f0c6ef3d04911ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/151a01ce5fec3b22c7a8a0818f0c6ef3d04911ad..pull/583228/head))
Merge: [`5b541c7febbd07766862f3b4d781fe8dae193274`](https://github.com/NixOS/nixpkgs/commit/5b541c7febbd07766862f3b4d781fe8dae193274)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42153296756/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r7s1lsds3w1n3w758dzz99lfw1pxn489-yajl-tcl-1.9.0 \
  /nix/store/p1any57j525m5920g9s9ks33nagj77fk-yajl-tcl-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lx33h30jnyd4f7svsvn9amckr9m1cczf-yajl-tcl-1.9.0 \
  /nix/store/3bmrr02wgzl0ki13h4s77hp3hk9gpa36-yajl-tcl-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tcl8Packages.yajl-tcl
- tcl9Packages.yajl-tcl

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- tcl8Packages.yajl-tcl
- tcl9Packages.yajl-tcl

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- tcl8Packages.yajl-tcl
- tcl9Packages.yajl-tcl
