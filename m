From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lambda-rie: 1.37 -> 1.38
Date: Tue, 03 Nov 2026 10:51:26 +0000
Message-ID: <581202.c6601734397@nixpkgs.nixlore.dev>
In-Reply-To: <581202@nixpkgs.nixlore.dev>
References: <581202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581202#issuecomment-6601734397
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581202`
Commit: [`29070e53c4062b9f5623498e7aebbfc86595d162`](https://github.com/NixOS/nixpkgs/commit/29070e53c4062b9f5623498e7aebbfc86595d162) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29070e53c4062b9f5623498e7aebbfc86595d162..pull/581202/head))
Merge: [`10bc6f5e8a947624003c1d4c244bea06d1eac878`](https://github.com/NixOS/nixpkgs/commit/10bc6f5e8a947624003c1d4c244bea06d1eac878)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41621378734/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fmls55bg9hvw150069kzdn2bf1kx4avd-aws-lambda-runtime-interface-emulator-1.38
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f2zxbki67ywp1gpik6x2rygs2jfmm5ci-aws-lambda-runtime-interface-emulator-1.38
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zqqjjn7mf5vbpc11bv16xb2l8bcy6y3y-aws-lambda-runtime-interface-emulator-1.38
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aws-lambda-rie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aws-lambda-rie

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aws-lambda-rie
