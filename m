From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli-extensions.azure-devops: 1.0.9 -> 1.0.10
Date: Fri, 30 Oct 2026 12:30:00 +0000
Message-ID: <578746.c6522882277@nixpkgs.nixlore.dev>
In-Reply-To: <578746@nixpkgs.nixlore.dev>
References: <578746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578746#issuecomment-6522882277
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578746`
Commit: [`39c518042b1059aea559a9439f478be37d9b907a`](https://github.com/NixOS/nixpkgs/commit/39c518042b1059aea559a9439f478be37d9b907a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39c518042b1059aea559a9439f478be37d9b907a..pull/578746/head))
Merge: [`c25faea36b19580888091b7a5f4e29321ab65e4b`](https://github.com/NixOS/nixpkgs/commit/c25faea36b19580888091b7a5f4e29321ab65e4b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41054113613/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjv20rggjwgbm4as1z9y4yv2y1v5ip88-python3.14-azure-devops-1.0.10 \
  /nix/store/bsm8cpdclpn12f581sgi7j31b31h72y4-python3.14-azure-devops-1.0.10-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibrylv0k4ddbdxxpp268c0nimgrk2bql-python3.14-azure-devops-1.0.10-dist \
  /nix/store/6z9ch73psva7p79zci7m7jbqabbyrl85-python3.14-azure-devops-1.0.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9n8swnhnmj3p3vvrf7acgzrqzqxnifdj-python3.14-azure-devops-1.0.10 \
  /nix/store/cs9gi69b2ib0pbbfvwgwhxdniblaz16s-python3.14-azure-devops-1.0.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.azure-devops

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-cli-extensions.azure-devops

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-cli-extensions.azure-devops
