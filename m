From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latte-integrale: fix build with stdc++17
Date: Mon, 19 Oct 2026 07:02:05 +0000
Message-ID: <575710.c6261618329@nixpkgs.nixlore.dev>
In-Reply-To: <575710@nixpkgs.nixlore.dev>
References: <575710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575710#issuecomment-6261618329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575710`
Commit: [`5a6d34f84a170c3975ab679f3604f4295e49ba06`](https://github.com/NixOS/nixpkgs/commit/5a6d34f84a170c3975ab679f3604f4295e49ba06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a6d34f84a170c3975ab679f3604f4295e49ba06..pull/575710/head))
Merge: [`4df7504cc64e1abae21da8bc5979e1322dd6e1ec`](https://github.com/NixOS/nixpkgs/commit/4df7504cc64e1abae21da8bc5979e1322dd6e1ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39212900223/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31w32caavzxn4cd8s0p2lxpmm8fl8scc-latte-integrale-1.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynlwx58kx9i8irrl4s0gp63kcjlva4nv-latte-integrale-1.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- latte-integrale

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- latte-integrale

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- latte-integrale
