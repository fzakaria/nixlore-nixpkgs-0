From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.linearmodels: 7.0 -> 7.1
Date: Fri, 30 Oct 2026 09:21:23 +0000
Message-ID: <579864.c6519362690@nixpkgs.nixlore.dev>
In-Reply-To: <579864@nixpkgs.nixlore.dev>
References: <579864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579864#issuecomment-6519362690
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579864`
Commit: [`6101e3a78c170b2ce2972b11a6f1465bfeae00bc`](https://github.com/NixOS/nixpkgs/commit/6101e3a78c170b2ce2972b11a6f1465bfeae00bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6101e3a78c170b2ce2972b11a6f1465bfeae00bc..pull/579864/head))
Merge: [`f1a11d16aa557e3ac4609dcec233ea14bf74430f`](https://github.com/NixOS/nixpkgs/commit/f1a11d16aa557e3ac4609dcec233ea14bf74430f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41023072506/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9nypyfwhpcg4ck1921d0p7gb6imgfl35-python3.13-linearmodels-7.1-dist \
  /nix/store/p6nx0k9ahmlsq21qbjbpi62d075dbmm8-python3.13-linearmodels-7.1 \
  /nix/store/5a8b66zsc97y7qyndmhxf6dsc52bcxfz-python3.14-linearmodels-7.1 \
  /nix/store/8c90dx85yqgzzn36fqzxa2fbgn5mdajn-python3.14-linearmodels-7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/647nc9yk6zmqbxhzavkzzmj21p3dqrlh-python3.14-linearmodels-7.1-dist \
  /nix/store/js3a1b5aw6r5i4hz668wzppm71j2hhv0-python3.14-linearmodels-7.1 \
  /nix/store/z9lkkd4d4pigyahf6s511z6da06w8w6h-python3.13-linearmodels-7.1-dist \
  /nix/store/89f9bhblvqpxhrf6rby2nl4cpi53658s-python3.13-linearmodels-7.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.linearmodels
- python314Packages.linearmodels

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.linearmodels
- python313Packages.linearmodels

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.linearmodels
- python314Packages.linearmodels
