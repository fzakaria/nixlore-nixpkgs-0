From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgschema: 1.13.1 -> 1.13.3
Date: Mon, 19 Oct 2026 10:33:44 +0000
Message-ID: <575805.c6265207008@nixpkgs.nixlore.dev>
In-Reply-To: <575805@nixpkgs.nixlore.dev>
References: <575805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575805#issuecomment-6265207008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575805`
Commit: [`e983762e5ee8b3179270dce68404e678eea42bd2`](https://github.com/NixOS/nixpkgs/commit/e983762e5ee8b3179270dce68404e678eea42bd2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e983762e5ee8b3179270dce68404e678eea42bd2..pull/575805/head))
Merge: [`ec1f40d639e53ff84108b1afb31819cfe237d7d0`](https://github.com/NixOS/nixpkgs/commit/ec1f40d639e53ff84108b1afb31819cfe237d7d0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39237280534/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/smnkh65y3cza9nq3k2b7a079d39p8fzm-pgschema-1.13.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/isnsm5bqyj8sv06q37375a2dnf329dyi-pgschema-1.13.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jjnh6n9rmjjmwi9syi98bvri2jmxjkb-pgschema-1.13.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgschema

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgschema

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pgschema
