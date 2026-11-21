From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manifest-tool: 2.2.2 -> 2.2.3
Date: Sat, 21 Nov 2026 23:40:31 +0000
Message-ID: <591104.c7071030018@nixpkgs.nixlore.dev>
In-Reply-To: <591104@nixpkgs.nixlore.dev>
References: <591104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591104#issuecomment-7071030018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591104`
Commit: [`8270e6a048064e9fe9f0d77beb4fe5938e37d523`](https://github.com/NixOS/nixpkgs/commit/8270e6a048064e9fe9f0d77beb4fe5938e37d523) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8270e6a048064e9fe9f0d77beb4fe5938e37d523..pull/591104/head))
Merge: [`82d19a77ecb9355c8650da564f415c9ed6c5acee`](https://github.com/NixOS/nixpkgs/commit/82d19a77ecb9355c8650da564f415c9ed6c5acee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962134616/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qr1k5csai8ggnvj01zd3vn6x5vcmb8c8-manifest-tool-2.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/an1sgfxk74hdm07nnxjpsl5rrsvyj5rb-manifest-tool-2.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s13g7j9ybdhfmp75zgb40178dg1pjy9h-manifest-tool-2.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- manifest-tool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- manifest-tool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- manifest-tool
