From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] silver-platter: 0.8.4 -> 0.8.7
Date: Fri, 30 Oct 2026 17:06:37 +0000
Message-ID: <570986.c6528637264@nixpkgs.nixlore.dev>
In-Reply-To: <570986@nixpkgs.nixlore.dev>
References: <570986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570986#issuecomment-6528637264
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570986`
Commit: [`71b700b2745bce47d8219e124d0267cfdfc65773`](https://github.com/NixOS/nixpkgs/commit/71b700b2745bce47d8219e124d0267cfdfc65773) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71b700b2745bce47d8219e124d0267cfdfc65773..pull/570986/head))
Merge: [`12582423e911c4113c122a7e184f30cad435e7c2`](https://github.com/NixOS/nixpkgs/commit/12582423e911c4113c122a7e184f30cad435e7c2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41091461627/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rwpvjg9z8ncjz712cdhdnml3cvcdk4l8-silver-platter-0.8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/grqrxigfnzw0rbsxaavbrfxfz31kwwp4-silver-platter-0.8.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4sxyn4icdznbb303xhllm0qiw42ifrz-silver-platter-0.8.6
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.silver-platter
- python313Packages.silver-platter

  :white_check_mark: 1 package built:

- silver-platter

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 1 package built:

- silver-platter

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 1 package built:

- silver-platter
