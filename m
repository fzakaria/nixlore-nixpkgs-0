From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestro: 2.12.0 -> 2.12.1
Date: Tue, 03 Nov 2026 05:38:40 +0000
Message-ID: <582362.c6596357148@nixpkgs.nixlore.dev>
In-Reply-To: <582362@nixpkgs.nixlore.dev>
References: <582362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582362#issuecomment-6596357148
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582362`
Commit: [`26a02139e962ef12f918a4a5b9afd3346ef2067a`](https://github.com/NixOS/nixpkgs/commit/26a02139e962ef12f918a4a5b9afd3346ef2067a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26a02139e962ef12f918a4a5b9afd3346ef2067a..pull/582362/head))
Merge: [`ca6d816ab2ecd9bbb7144295363ff7abc5b778b9`](https://github.com/NixOS/nixpkgs/commit/ca6d816ab2ecd9bbb7144295363ff7abc5b778b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583792216/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1fx9if92c5f8i6d2wj0bjkk2a431j275-maestro-2.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/58i8yiy32l98fsz130lzd9v6ijsxrzwl-maestro-2.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ryf60pjkghw708sjj525xxyjnljzkajq-maestro-2.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- maestro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- maestro

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- maestro
