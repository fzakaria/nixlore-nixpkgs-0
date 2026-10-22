From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudachi-rs: 0.6.11 -> 0.7.0
Date: Thu, 22 Oct 2026 03:48:13 +0000
Message-ID: <566446.c6332202891@nixpkgs.nixlore.dev>
In-Reply-To: <566446@nixpkgs.nixlore.dev>
References: <566446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566446#issuecomment-6332202891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566446`
Commit: [`a5b291292814fa09fd2cf0b268e9bf11aa638f3b`](https://github.com/NixOS/nixpkgs/commit/a5b291292814fa09fd2cf0b268e9bf11aa638f3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5b291292814fa09fd2cf0b268e9bf11aa638f3b..pull/566446/head))
Merge: [`ca048ec00d96c295cbf2320d326f1fc118cc2891`](https://github.com/NixOS/nixpkgs/commit/ca048ec00d96c295cbf2320d326f1fc118cc2891)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39712766326/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w3wi59rd0ws86ib59w9cnal6zxbga1k2-sudachi-rs-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9p81j9nfcgx0ywamwhkp89850axbqp8q-sudachi-rs-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7jfwgaw37nrc8l4icqfgp2xxdbrhdmj-sudachi-rs-0.7.0
```
---
### `x86_64-linux`

  :x: 9 packages failed to build:

- piper-tts
- python313Packages.pyopenjtalk-plus
- python313Packages.sudachipy
- python314Packages.pyopenjtalk-plus
- python314Packages.sudachipy
- calibre
- wyoming-piper
- unbook
- convertx

  :white_check_mark: 1 package built:

- sudachi-rs

---
### `aarch64-linux`

  :x: 9 packages failed to build:

- piper-tts
- calibre
- python313Packages.sudachipy
- python314Packages.pyopenjtalk-plus
- python314Packages.sudachipy
- unbook
- wyoming-piper
- python313Packages.pyopenjtalk-plus
- convertx

  :white_check_mark: 1 package built:

- sudachi-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- piper-tts
- python313Packages.pyopenjtalk-plus
- python313Packages.sudachipy
- python314Packages.pyopenjtalk-plus
- python314Packages.sudachipy
- wyoming-piper

  :white_check_mark: 1 package built:

- sudachi-rs
