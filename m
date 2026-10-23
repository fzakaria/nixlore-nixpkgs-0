From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysnmp-pyasn1: 1.2.0 -> 2.0.2
Date: Fri, 23 Oct 2026 00:39:05 +0000
Message-ID: <561214.c6354549525@nixpkgs.nixlore.dev>
In-Reply-To: <561214@nixpkgs.nixlore.dev>
References: <561214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561214#issuecomment-6354549525
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561214`
Commit: [`fb6719b1d3a825d24b3eddecb3fdaa4a525d58c1`](https://github.com/NixOS/nixpkgs/commit/fb6719b1d3a825d24b3eddecb3fdaa4a525d58c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb6719b1d3a825d24b3eddecb3fdaa4a525d58c1..pull/561214/head))
Merge: [`cf4c3951be4472178e74f318c088e924bf9154ef`](https://github.com/NixOS/nixpkgs/commit/cf4c3951be4472178e74f318c088e924bf9154ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39877424361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cns9xz12w3sbxnisj7b7as20a1igp9ak-python3.14-pysnmp-pyasn1-2.0.2 \
  /nix/store/diw92lag9dnmyzfh63m245lmzgnh3z7y-python3.13-pysnmp-pyasn1-2.0.2 \
  /nix/store/5gn1ivvyn0xxj72wib3jm9gh1fvpdpwh-python3.13-pysnmp-pyasn1-2.0.2-dist \
  /nix/store/ix8g1kl1r1hqdjls1n1gw5cgdpn412mg-python3.14-pysnmp-pyasn1-2.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gpsajkasx5p07lwsysx1xbwik1bvdfvl-python3.13-pysnmp-pyasn1-2.0.2 \
  /nix/store/m1dzyibwbh4rbrx8ya14sxsn9zxwf4gf-python3.13-pysnmp-pyasn1-2.0.2-dist \
  /nix/store/ghqgz0zbh04wflw7rwzgagf83ld69c0h-python3.14-pysnmp-pyasn1-2.0.2-dist \
  /nix/store/bca8y46nffl2jm7646ay1vr3aqy1b1ib-python3.14-pysnmp-pyasn1-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jafaf911xr3v1vlm8kagbs7v6kmxs60i-python3.13-pysnmp-pyasn1-2.0.2 \
  /nix/store/m08h7c4806j01vmzh7jgnwr5sqwgg72h-python3.14-pysnmp-pyasn1-2.0.2 \
  /nix/store/iz5hzybhqxwiq7cfgn1vnpmzzjnbrixp-python3.13-pysnmp-pyasn1-2.0.2-dist \
  /nix/store/a5zfpdsivl7j2ch5v5mgzs2cqy7l6n4i-python3.14-pysnmp-pyasn1-2.0.2-dist
```
---
### `x86_64-linux`

  :x: 5 packages failed to build:

- python313Packages.pysnmplib
- python314Packages.blocksat-cli
- python314Packages.pysnmplib
- blocksat-cli
- python313Packages.blocksat-cli

  :white_check_mark: 2 packages built:

- python313Packages.pysnmp-pyasn1
- python314Packages.pysnmp-pyasn1

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- python313Packages.pysnmplib
- blocksat-cli
- python314Packages.pysnmplib
- python314Packages.blocksat-cli
- python313Packages.blocksat-cli

  :white_check_mark: 2 packages built:

- python313Packages.pysnmp-pyasn1
- python314Packages.pysnmp-pyasn1

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- blocksat-cli
- python313Packages.blocksat-cli
- python313Packages.pysnmplib
- python314Packages.blocksat-cli
- python314Packages.pysnmplib

  :white_check_mark: 2 packages built:

- python313Packages.pysnmp-pyasn1
- python314Packages.pysnmp-pyasn1
