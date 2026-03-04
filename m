From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.5.6 -> 0.5.8
Date: Wed, 04 Mar 2026 09:01:42 +0000
Message-ID: <496481.c3996179047@nixpkgs.nixlore.dev>
In-Reply-To: <496481@nixpkgs.nixlore.dev>
References: <496481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496481#issuecomment-3996179047
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496481`
Commit: [`2aa4633c665fa41d2cbf85f81be684901d1a4600`](https://github.com/NixOS/nixpkgs/commit/2aa4633c665fa41d2cbf85f81be684901d1a4600) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2aa4633c665fa41d2cbf85f81be684901d1a4600..pull/496481/head))
Merge: [`082aec65207d5e07e696a1a0b1d2cb833c8fe034`](https://github.com/NixOS/nixpkgs/commit/082aec65207d5e07e696a1a0b1d2cb833c8fe034)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/22661807835

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496481-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ib69dr5zywpdvswv5w6fwxss8j1w7d8j-treemd-0.5.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-496481-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c85q6br2dqa1lj647za4yayf7c2lm4mb-treemd-0.5.8
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496481-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9c48kk9hb3llmckksh720vgdsr3ckln7-treemd-0.5.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-496481-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fn26m05fh6kyi4phxl66nv8hl8wzv0w5-treemd-0.5.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
