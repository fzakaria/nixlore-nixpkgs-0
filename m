From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifsicle: 1.96 -> 1.98
Date: Sat, 24 Oct 2026 22:37:23 +0000
Message-ID: <573432.c6390413463@nixpkgs.nixlore.dev>
In-Reply-To: <573432@nixpkgs.nixlore.dev>
References: <573432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573432#issuecomment-6390413463
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 573432`
Commit: [`96b3632484880b387045c5f6387e6196f281047c`](https://github.com/NixOS/nixpkgs/commit/96b3632484880b387045c5f6387e6196f281047c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96b3632484880b387045c5f6387e6196f281047c..pull/573432/head))
Merge: [`83a2f8ffe0204236fd50f0704c3ad69cf6988e4f`](https://github.com/NixOS/nixpkgs/commit/83a2f8ffe0204236fd50f0704c3ad69cf6988e4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40138148542/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b3sj7mykjpxf0zz726ymd6184ywpdsc5-discourse-2026.9.0 \
  /nix/store/lzp4zljh7iwa1yjmbn34ya8l9c6xv7r8-image_optim-0.31.4 \
  /nix/store/99vibj9xj1ixy03a2pg5c36fnbvcmmhc-discourse-2026.9.0 \
  /nix/store/yii9nppjabrj0gq8dy7k2csad4l93g20-gifsicle-1.98 \
  /nix/store/k28k92qjjb1wi3vvf94rrw9jvdh8c5kr-mtPaint-3.50.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1cqy1vmz7pnlyv271qhisr3131ipysv7-discourse-2026.9.0 \
  /nix/store/kd0wi82nb3gwqd8s4v7xqj4ycixz8180-discourse-2026.9.0 \
  /nix/store/xawwpb74b4pmrpq43f0sblhmwqgjpi8d-gifsicle-1.98 \
  /nix/store/fh9zc65vmcz12lqxn1pnh1cfxkk9pzan-image_optim-0.31.4 \
  /nix/store/9mgkjz4dyyff2i90jks776b5bd76y1cg-mtPaint-3.50.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bfyd19zn7m5b747ixfz4ql227vbbk09p-image_optim-0.31.4 \
  /nix/store/zk0xjyf7qzjayi61c8p2kg3jx1l501rb-gifsicle-1.98
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gifsicle
- image_optim
- mtpaint
- discourse
- discourseAllPlugins

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gifsicle
- image_optim
- mtpaint
- discourse
- discourseAllPlugins

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- gifsicle
- image_optim
