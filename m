From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sofar-modbus: 0.18.0 -> 0.25.3
Date: Sat, 31 Oct 2026 05:28:16 +0000
Message-ID: <575550.c6539563468@nixpkgs.nixlore.dev>
In-Reply-To: <575550@nixpkgs.nixlore.dev>
References: <575550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575550#issuecomment-6539563468
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575550`
Commit: [`fad99b9681e537e14b297c410f8a5b9a9f2407ac`](https://github.com/NixOS/nixpkgs/commit/fad99b9681e537e14b297c410f8a5b9a9f2407ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fad99b9681e537e14b297c410f8a5b9a9f2407ac..pull/575550/head))
Merge: [`67b8456d70cc50fa7e91c074d5e3f4526dd47c3d`](https://github.com/NixOS/nixpkgs/commit/67b8456d70cc50fa7e91c074d5e3f4526dd47c3d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41172497172/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/95az5b6xk0nzazr08pipm4clfs691njj-python3.13-sofar-modbus-0.25.3-dist \
  /nix/store/r2wychbz8inabc6x3xgcqcw5rx29470z-python3.14-sofar-modbus-0.25.3-dist \
  /nix/store/qynq4ci07vr7qy6kgn7j4af53hw2x7ba-python3.14-sofar-modbus-0.25.3 \
  /nix/store/9xnfpk9jlp8c51kjrj9bsqnkddlh4cg5-python3.13-sofar-modbus-0.25.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2knwx7wvh1pfm0n7prlm0lwcxwr6qy3p-python3.13-sofar-modbus-0.25.3 \
  /nix/store/jn74plrpx5224l0m76mnc1afbb6n7jc0-python3.14-sofar-modbus-0.25.3 \
  /nix/store/gfsrm297lxkpfxlsgl0v746sfjy2gpgb-python3.14-sofar-modbus-0.25.3-dist \
  /nix/store/zgp774v3lrwa0580hlw0rzkxhnday397-python3.13-sofar-modbus-0.25.3-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.sofar

  :white_check_mark: 2 packages built:

- python314Packages.sofar-modbus
- python313Packages.sofar-modbus

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.sofar

  :white_check_mark: 2 packages built:

- python313Packages.sofar-modbus
- python314Packages.sofar-modbus
