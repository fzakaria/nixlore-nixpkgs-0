From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.truffleruby: 34.0.1 -> 40.1.1
Date: Tue, 03 Nov 2026 13:32:17 +0000
Message-ID: <565089.c6605166786@nixpkgs.nixlore.dev>
In-Reply-To: <565089@nixpkgs.nixlore.dev>
References: <565089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565089#issuecomment-6605166786
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 565089`
Commit: [`308bff9b0b4d09a6f603cdc4ede953d376858d7e`](https://github.com/NixOS/nixpkgs/commit/308bff9b0b4d09a6f603cdc4ede953d376858d7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/308bff9b0b4d09a6f603cdc4ede953d376858d7e..pull/565089/head))
Merge: [`fdd7eef7b86e9353be4fede8d82f780735673dbe`](https://github.com/NixOS/nixpkgs/commit/fdd7eef7b86e9353be4fede8d82f780735673dbe)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41643395362/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ix7zp5w4rdhch435cx2b216mih0ry4xy-truffleruby-40.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zrvgl9a164zii5b846hiaiyvshhfcqlp-truffleruby-40.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sc0105gxn7wrnghs10lghc1950k5asbz-truffleruby-40.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.truffleruby

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.truffleruby

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- graalvmPackages.truffleruby
