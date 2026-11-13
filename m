From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rchitect: 0.5.2 -> 0.6.0
Date: Fri, 13 Nov 2026 07:43:44 +0000
Message-ID: <587413.c6847185010@nixpkgs.nixlore.dev>
In-Reply-To: <587413@nixpkgs.nixlore.dev>
References: <587413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587413#issuecomment-6847185010
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587413`
Commit: [`4e199dfca2f9167e0319ab4b3b0ea84515928979`](https://github.com/NixOS/nixpkgs/commit/4e199dfca2f9167e0319ab4b3b0ea84515928979) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e199dfca2f9167e0319ab4b3b0ea84515928979..pull/587413/head))
Merge: [`06eccdbfae8c4b753dc37f6fe5ca47951b9fd2ce`](https://github.com/NixOS/nixpkgs/commit/06eccdbfae8c4b753dc37f6fe5ca47951b9fd2ce)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43386800529/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rqnm0iz9fnr6ch6qrxn93lpmrvf04v9i-python3.14-rchitect-0.6.0 \
  /nix/store/4imr2qmnp0i971x3s89mih3hj29dwvl8-python3.14-rchitect-0.6.0-dist \
  /nix/store/fjhalkan3gb0cq6a8jyzzrqd9r5lyypp-python3.13-rchitect-0.6.0 \
  /nix/store/nswjk1vz83ddj3rskk4p5f2bg1nsqak7-python3.13-rchitect-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cv737yylrshnw7l09qhmi2w6ikpzy021-python3.14-rchitect-0.6.0 \
  /nix/store/dhbhpln8na7a3ysd3gk1jaspbw2cllzl-python3.13-rchitect-0.6.0-dist \
  /nix/store/l5r2gcc1si6idsrkcl7sgx2fj3x7bxbg-python3.13-rchitect-0.6.0 \
  /nix/store/mscrpg47wgjlrqm71p6fy1npr937sw65-python3.14-rchitect-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jhgkzpqcpl1wa9d1bhb29y4dlfvn6lq-python3.14-rchitect-0.6.0 \
  /nix/store/x3rb8lw9zdabalqm1k2wybasw81ncj1d-python3.13-rchitect-0.6.0-dist \
  /nix/store/7d2rfgpk5r1l5pvnc9cx8lzqacw52mp0-python3.14-rchitect-0.6.0-dist \
  /nix/store/54lzfkx7gz3x7bk4a2x20qf5xgxqdi3y-python3.13-rchitect-0.6.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- radian
- vscode-extensions.reditorsupport.r

  :white_check_mark: 2 packages built:

- python314Packages.rchitect
- python313Packages.rchitect

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- radian
- vscode-extensions.reditorsupport.r

  :white_check_mark: 2 packages built:

- python314Packages.rchitect
- python313Packages.rchitect

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- radian
- vscode-extensions.reditorsupport.r

  :white_check_mark: 2 packages built:

- python313Packages.rchitect
- python314Packages.rchitect
