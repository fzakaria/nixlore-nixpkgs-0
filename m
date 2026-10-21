From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyunormalize: 17.0.0 -> 18.0.0
Date: Wed, 21 Oct 2026 08:39:38 +0000
Message-ID: <570434.c6311768944@nixpkgs.nixlore.dev>
In-Reply-To: <570434@nixpkgs.nixlore.dev>
References: <570434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570434#issuecomment-6311768944
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570434`
Commit: [`faf6d5c8be3b6ad23cc74a692b517e804ddc49f9`](https://github.com/NixOS/nixpkgs/commit/faf6d5c8be3b6ad23cc74a692b517e804ddc49f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/faf6d5c8be3b6ad23cc74a692b517e804ddc49f9..pull/570434/head))
Merge: [`884c0c5c1dd5c31b5f885d93a685fed4e287473b`](https://github.com/NixOS/nixpkgs/commit/884c0c5c1dd5c31b5f885d93a685fed4e287473b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39565277339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pkhf1k0qqirzqnlivjccxf8av3dwhpb0-python3.14-pyunormalize-18.0.0-dist \
  /nix/store/94fijs04ldjfgxbzs3fqb73q04zcphfx-python3.13-pyunormalize-18.0.0 \
  /nix/store/gxfamqyirfmxf2kqy8hxrl05f0j65vwx-python3.13-pyunormalize-18.0.0-dist \
  /nix/store/wvcvvpnxsnxr678r1x963v4j4nw01jp3-python3.14-pyunormalize-18.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/88n7266zdgg96s2jdwf2jism98sa8s0y-python3.14-pyunormalize-18.0.0-dist \
  /nix/store/qsswfw9dkiwhsd3hw97n7ppaimq13ycv-python3.14-pyunormalize-18.0.0 \
  /nix/store/pmg5ms8c624v7yslsacyyv3ispf3a218-python3.13-pyunormalize-18.0.0-dist \
  /nix/store/bza9a7g396987xgnd8zzx201i4fi0dhx-python3.13-pyunormalize-18.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cva5438bgpp5y255z2d3dgrc8xil3n56-python3.14-pyunormalize-18.0.0 \
  /nix/store/akfvlrzm6y39wlw8shz7yn7zqdffs9jx-python3.13-pyunormalize-18.0.0 \
  /nix/store/6dzn0p44dfgwa1zf80b28ss6q99j3wr6-python3.14-pyunormalize-18.0.0-dist \
  /nix/store/2g9f2gy3nkhyhm5z21iaa7bly4jm559q-python3.13-pyunormalize-18.0.0-dist
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- python313Packages.web3
- echidna
- python314Packages.web3
- slither-analyzer
- python313Packages.slither-analyzer
- python314Packages.slither-analyzer
- trezorctl

  :white_check_mark: 2 packages built:

- python313Packages.pyunormalize
- python314Packages.pyunormalize

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- echidna
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- python313Packages.web3
- python313Packages.slither-analyzer
- trezorctl

  :white_check_mark: 2 packages built:

- python313Packages.pyunormalize
- python314Packages.pyunormalize

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- echidna
- python313Packages.slither-analyzer
- python313Packages.web3
- python314Packages.slither-analyzer
- python314Packages.web3
- slither-analyzer
- trezorctl

  :white_check_mark: 2 packages built:

- python313Packages.pyunormalize
- python314Packages.pyunormalize
