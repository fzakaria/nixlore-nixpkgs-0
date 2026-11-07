From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunxi-tools: 0-unstable-2025-03-29 -> 0-unstable-2026-11-05
Date: Sat, 07 Nov 2026 12:16:57 +0000
Message-ID: <523710.c6706826609@nixpkgs.nixlore.dev>
In-Reply-To: <523710@nixpkgs.nixlore.dev>
References: <523710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523710#issuecomment-6706826609
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 523710`
Commit: [`2c1da48d03e8887155ab0f405d825a06bb01aa3f`](https://github.com/NixOS/nixpkgs/commit/2c1da48d03e8887155ab0f405d825a06bb01aa3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c1da48d03e8887155ab0f405d825a06bb01aa3f..pull/523710/head))
Merge: [`95df64c44715933a9a263cdb0b91b22174eacf8a`](https://github.com/NixOS/nixpkgs/commit/95df64c44715933a9a263cdb0b91b22174eacf8a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42370384774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2pg2sb0b46rf2k74448zinkzxvwqa40-sunxi-tools-0-unstable-2026-11-05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10m0nxbnw65fb14bc104bghpasdwplv4-sunxi-tools-0-unstable-2026-11-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljv24yhrndfn1qwffwfwwjmq78gsy7zf-sunxi-tools-0-unstable-2026-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sunxi-tools

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sunxi-tools
