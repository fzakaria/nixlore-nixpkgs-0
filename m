From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deploy-rs: 0-unstable-2026-10-07 -> 1.0.0
Date: Mon, 26 Oct 2026 21:36:36 +0000
Message-ID: <576310.c6427922877@nixpkgs.nixlore.dev>
In-Reply-To: <576310@nixpkgs.nixlore.dev>
References: <576310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576310#issuecomment-6427922877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576310`
Commit: [`d3b1e49693679a75533d402f4e07e6aa4e22420f`](https://github.com/NixOS/nixpkgs/commit/d3b1e49693679a75533d402f4e07e6aa4e22420f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3b1e49693679a75533d402f4e07e6aa4e22420f..pull/576310/head))
Merge: [`b8ac56eaaed052085e3eb807ae33112f60cb6409`](https://github.com/NixOS/nixpkgs/commit/b8ac56eaaed052085e3eb807ae33112f60cb6409)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40404894781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kl8h4sy932iw3s1jr4bfci1lrrjgl0fl-deploy-rs-1.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hpz48jmv0jxv61vpmlq63043nvw4s0as-deploy-rs-1.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- deploy-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- deploy-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- deploy-rs
