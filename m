From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-watch: 1.2.8 -> 1.2.9
Date: Mon, 19 Oct 2026 11:29:44 +0000
Message-ID: <575649.c6266163045@nixpkgs.nixlore.dev>
In-Reply-To: <575649@nixpkgs.nixlore.dev>
References: <575649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575649#issuecomment-6266163045
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575649`
Commit: [`4eeffbbecd189893f829373a63079c24209e3284`](https://github.com/NixOS/nixpkgs/commit/4eeffbbecd189893f829373a63079c24209e3284) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4eeffbbecd189893f829373a63079c24209e3284..pull/575649/head))
Merge: [`3564d0d494cd50eddea2e648029a3d7b29816fbf`](https://github.com/NixOS/nixpkgs/commit/3564d0d494cd50eddea2e648029a3d7b29816fbf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39244447158/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wzrsdqm9n8lj8g1fqhvsxhmvlbv1m40n-elm-watch-1.2.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1ap97px1b0wvldk1cd7bqyakih2v7i9-elm-watch-1.2.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dfk2aiw0s47vh2yqsbfnwpjfksqxizjz-elm-watch-1.2.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-watch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- elmPackages.elm-watch

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- elmPackages.elm-watch
