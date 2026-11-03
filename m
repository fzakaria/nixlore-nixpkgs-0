From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylamarzocco: 2.4.4 -> 2.5.4
Date: Tue, 03 Nov 2026 07:23:56 +0000
Message-ID: <581984.c6597867163@nixpkgs.nixlore.dev>
In-Reply-To: <581984@nixpkgs.nixlore.dev>
References: <581984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581984#issuecomment-6597867163
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581984`
Commit: [`7538cdaae73b86863811137f7d7020780a3fc956`](https://github.com/NixOS/nixpkgs/commit/7538cdaae73b86863811137f7d7020780a3fc956) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7538cdaae73b86863811137f7d7020780a3fc956..pull/581984/head))
Merge: [`47a0bc4357aea97acb1b3c3187e5df953fae66b0`](https://github.com/NixOS/nixpkgs/commit/47a0bc4357aea97acb1b3c3187e5df953fae66b0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41593797395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mlyifdrf3cvjzvfz6xwzr2k8frvdi9z-python3.13-pylamarzocco-2.5.4 \
  /nix/store/h38p7yfvb7bmp0qfhnq54z0k4sa0nq8a-python3.14-pylamarzocco-2.5.4 \
  /nix/store/n6dj8f0v3wbqnpiczrsipigpad5gl093-python3.14-pylamarzocco-2.5.4-dist \
  /nix/store/xmlc4074p5s1f6ybiqqrm1apysxkjphj-python3.13-pylamarzocco-2.5.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08l61ln8cm1zc5vc3b8q74idrhsa6nmr-python3.14-pylamarzocco-2.5.4-dist \
  /nix/store/47hkcrag3l8jc77zjjla7n9bc994k61r-python3.14-pylamarzocco-2.5.4 \
  /nix/store/fhfcz1wpwb33wgr6q10zw8yssjspw4i4-python3.13-pylamarzocco-2.5.4-dist \
  /nix/store/pyl0hibncsq7lfmnbamz4s4q4596zz07-python3.13-pylamarzocco-2.5.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qw4nyyl2i8xw25xcbflfbs678b8clzai-python3.13-pylamarzocco-2.5.4 \
  /nix/store/62vw4rbfvvy4a9r5vymy7vc3zlq4w1a2-python3.14-pylamarzocco-2.5.4 \
  /nix/store/lr10i0g16axf10j09dn4i4w7pi06zqxl-python3.13-pylamarzocco-2.5.4-dist \
  /nix/store/5fgijwvly8v4xjs42n3lf7v6hllk8cpb-python3.14-pylamarzocco-2.5.4-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  :white_check_mark: 2 packages built:

- python314Packages.pylamarzocco
- python313Packages.pylamarzocco

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.lamarzocco

  :white_check_mark: 2 packages built:

- python314Packages.pylamarzocco
- python313Packages.pylamarzocco

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pylamarzocco
- python314Packages.pylamarzocco
