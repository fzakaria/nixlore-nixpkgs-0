From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sofar-modbus: 0.18.0 -> 0.25.3
Date: Mon, 19 Oct 2026 22:41:52 +0000
Message-ID: <575550.c6278962547@nixpkgs.nixlore.dev>
In-Reply-To: <575550@nixpkgs.nixlore.dev>
References: <575550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575550#issuecomment-6278962547
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575550`
Commit: [`4b7c915cf95dbe8e8e251cb824b799c64b99397f`](https://github.com/NixOS/nixpkgs/commit/4b7c915cf95dbe8e8e251cb824b799c64b99397f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4b7c915cf95dbe8e8e251cb824b799c64b99397f..pull/575550/head))
Merge: [`15db4d3645dc710f61b0ff99597c9c2f0ab78b1a`](https://github.com/NixOS/nixpkgs/commit/15db4d3645dc710f61b0ff99597c9c2f0ab78b1a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39334516103/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6ah7z8sdcvmxr3bsc16qrswbxin1kxci-python3.14-sofar-modbus-0.23.0 \
  /nix/store/klmpdg0rlqxv9kp0imf3fi9fdalssmwj-python3.13-sofar-modbus-0.23.0-dist \
  /nix/store/3qdw7r43098k383yp77nbn2wlbdd70pg-python3.14-sofar-modbus-0.23.0-dist \
  /nix/store/11cvmwk6jkwr7par6yl80qhxgf42bgss-python3.13-sofar-modbus-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4dj51343225l90mwisn0hzhvq1lm6aq-python3.14-sofar-modbus-0.23.0 \
  /nix/store/8qds149bxv6v65245pgfmd94ylz9b1z8-python3.13-sofar-modbus-0.23.0-dist \
  /nix/store/zq7bbl9xs8apvwa7lnmig7jhlcxl3vrc-python3.14-sofar-modbus-0.23.0-dist \
  /nix/store/0h54rzzvv668h0hmx0i96950bi8kckfc-python3.13-sofar-modbus-0.23.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.sofar

  :white_check_mark: 2 packages built:

- python313Packages.sofar-modbus
- python314Packages.sofar-modbus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.sofar

  :white_check_mark: 2 packages built:

- python314Packages.sofar-modbus
- python313Packages.sofar-modbus

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
