From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/river: init, kwm: init at 0.3.0, kwim: init at 0.2.0
Date: Sat, 08 Aug 2026 06:57:52 +0000
Message-ID: <550395.c5225022205@nixpkgs.nixlore.dev>
In-Reply-To: <550395@nixpkgs.nixlore.dev>
References: <550395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550395#issuecomment-5225022205
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550395`
Commit: [`96863491693baf4cc11c6da9287783a31c16f88d`](https://github.com/NixOS/nixpkgs/commit/96863491693baf4cc11c6da9287783a31c16f88d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96863491693baf4cc11c6da9287783a31c16f88d..pull/550395/head))
Merge: [`3560356a784365f043cd89646483a94f3dd8e6cb`](https://github.com/NixOS/nixpkgs/commit/3560356a784365f043cd89646483a94f3dd8e6cb)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31244912259/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vbcch3016wj99ifbfiimvsyq2677dh5j-kwm-0.3.0 \
  /nix/store/h3am7gi3461a75x1s1zlhlk1b5pyiv46-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbsjyaq0rakwhgkzcz614a0hl7zfsvgf-config-nix-unit \
  /nix/store/v0fan5bbqq40xkj6vyl4bghyd3zwk83x-kwm-0.3.0
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- kwm
- tests.config-nix-unit

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- kwm
- tests.config-nix-unit
