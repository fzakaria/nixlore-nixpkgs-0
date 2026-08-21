From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogh: 366 -> 367
Date: Fri, 21 Aug 2026 08:13:23 +0000
Message-ID: <554547.c5367214300@nixpkgs.nixlore.dev>
In-Reply-To: <554547@nixpkgs.nixlore.dev>
References: <554547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554547#issuecomment-5367214300
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 554547`
Commit: [`0378aed2a6d7c9e298b4abc659ee77daa00a826d`](https://github.com/NixOS/nixpkgs/commit/0378aed2a6d7c9e298b4abc659ee77daa00a826d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0378aed2a6d7c9e298b4abc659ee77daa00a826d..pull/554547/head))
Merge: [`fb94b8311a1c6e9014f930b73242e368f170fac4`](https://github.com/NixOS/nixpkgs/commit/fb94b8311a1c6e9014f930b73242e368f170fac4)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/32461884766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqrxaky4j5cz17y79pccfs0lma7rn27j-gogh-367
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sn4lxdr4vh8psj6hs0im7wzqagllidkc-gogh-367
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9fr4dk3pyw6lgh5dakbkjfvmla7f8n7l-gogh-367
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gogh

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gogh

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- gogh
