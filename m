From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucontext: 1.5 -> 1.5.2
Date: Fri, 30 Oct 2026 17:11:21 +0000
Message-ID: <521035.c6528734744@nixpkgs.nixlore.dev>
In-Reply-To: <521035@nixpkgs.nixlore.dev>
References: <521035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521035#issuecomment-6528734744
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 521035 --eval local`
Commit: [`c23bd4aa0d25f8616de4ee6bd6766ec5ab084aa0`](https://github.com/NixOS/nixpkgs/commit/c23bd4aa0d25f8616de4ee6bd6766ec5ab084aa0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c23bd4aa0d25f8616de4ee6bd6766ec5ab084aa0..pull/521035/head))
Merge: [`0a90059e3ec17c171690694d1ed5b24ab7a7799e`](https://github.com/NixOS/nixpkgs/commit/0a90059e3ec17c171690694d1ed5b24ab7a7799e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41094978903/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pz302vn21spiv1y4f71f505mqzvh3xg6-libucontext-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fnfyqdgidf4yws6l6y0192h70v792yg-libucontext-1.5.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- lixStatic

  :white_check_mark: 1 package built:

- libucontext

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lixStatic

  :white_check_mark: 1 package built:

- libucontext
