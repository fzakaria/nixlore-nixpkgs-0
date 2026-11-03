From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: 0.44.2 -> 0.44.11
Date: Tue, 03 Nov 2026 09:41:42 +0000
Message-ID: <581482.c6600254008@nixpkgs.nixlore.dev>
In-Reply-To: <581482@nixpkgs.nixlore.dev>
References: <581482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581482#issuecomment-6600254008
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581482`
Commit: [`c82668e6a9be5393d476be563c17e36c8edd84bc`](https://github.com/NixOS/nixpkgs/commit/c82668e6a9be5393d476be563c17e36c8edd84bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c82668e6a9be5393d476be563c17e36c8edd84bc..pull/581482/head))
Merge: [`0d55d54b1bc44364d183ba494825007c1bbf9bee`](https://github.com/NixOS/nixpkgs/commit/0d55d54b1bc44364d183ba494825007c1bbf9bee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41611050211/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/10jskzbfll2jjy2ycsjkpyxvprhlqw6s-infisical-0.44.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/57nh3mjcg0xrq0gqrjkgz0lzj795clif-infisical-0.44.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zwr8cpyqrc6cbcb1g3alrgpyj45bh50r-infisical-0.44.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- infisical

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- infisical

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- infisical
