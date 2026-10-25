From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graaljs: 25.2.4 -> 25.6.5.1
Date: Sun, 25 Oct 2026 13:49:18 +0000
Message-ID: <525005.c6398459598@nixpkgs.nixlore.dev>
In-Reply-To: <525005@nixpkgs.nixlore.dev>
References: <525005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525005#issuecomment-6398459598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 525005`
Commit: [`db7c72960d1236437b1c07aeecba122207a07975`](https://github.com/NixOS/nixpkgs/commit/db7c72960d1236437b1c07aeecba122207a07975) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db7c72960d1236437b1c07aeecba122207a07975..pull/525005/head))
Merge: [`00d9918a6b0f5a858e0f811aa1aa4c6dce07a141`](https://github.com/NixOS/nixpkgs/commit/00d9918a6b0f5a858e0f811aa1aa4c6dce07a141)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40199069920/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kssnfahb162i7mih07f03ndkms58g7ay-graaljs-25.4.4.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i5kv14s5y5l7bbn8pd4v5dcj301p0i9m-graaljs-25.4.4.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0wbw84dpr871dxzr7apdiszfifi2d9wv-graaljs-25.4.4.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graaljs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graalvmPackages.graaljs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- graalvmPackages.graaljs
