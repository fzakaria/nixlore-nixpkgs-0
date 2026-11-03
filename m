From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysmartthings: 4.0.3 -> 4.1.0
Date: Tue, 03 Nov 2026 11:47:55 +0000
Message-ID: <580894.c6602992684@nixpkgs.nixlore.dev>
In-Reply-To: <580894@nixpkgs.nixlore.dev>
References: <580894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580894#issuecomment-6602992684
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580894`
Commit: [`c18653de0c0b5a33704ebff7e7c7f84c2688b5da`](https://github.com/NixOS/nixpkgs/commit/c18653de0c0b5a33704ebff7e7c7f84c2688b5da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c18653de0c0b5a33704ebff7e7c7f84c2688b5da..pull/580894/head))
Merge: [`dfc97cb033777e87e145bf04496f5b96b5bb24b9`](https://github.com/NixOS/nixpkgs/commit/dfc97cb033777e87e145bf04496f5b96b5bb24b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41629332333/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0pwxzqi4lf0mni3k3f8ilk949qm597pb-python3.13-pysmartthings-4.1.0 \
  /nix/store/d2ww0vwdwjj81rd82z1w088kx9vyi3ig-python3.14-pysmartthings-4.1.0 \
  /nix/store/7bgbl9y96l5j926fzg1h14cgj793az35-python3.13-pysmartthings-4.1.0-dist \
  /nix/store/wagms6v7mig823r13z24dzl1hhkmd0ll-python3.14-pysmartthings-4.1.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5k4y34r5rgaa82swmxa86a3ajk4497kq-python3.14-pysmartthings-4.1.0-dist \
  /nix/store/5ccdc5zn2zfzs29643cnay1a0ylpxscp-python3.13-pysmartthings-4.1.0-dist \
  /nix/store/a110ar6p2ay65crrcdi7kxdmm616wc77-python3.13-pysmartthings-4.1.0 \
  /nix/store/3ygh4w0k8bf5v0dafnb27yqyvr8djbs2-python3.14-pysmartthings-4.1.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.smartthings

  :white_check_mark: 2 packages built:

- python313Packages.pysmartthings
- python314Packages.pysmartthings

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.smartthings

  :white_check_mark: 2 packages built:

- python314Packages.pysmartthings
- python313Packages.pysmartthings

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pysmartthings
- python314Packages.pysmartthings
