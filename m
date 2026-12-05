From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymodbus: 3.16.2 -> 3.16.3
Date: Sat, 05 Dec 2026 14:33:59 +0000
Message-ID: <597911.c7439675215@nixpkgs.nixlore.dev>
In-Reply-To: <597911@nixpkgs.nixlore.dev>
References: <597911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597911#issuecomment-7439675215
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 597911`
Commit: [`f2b7e8aacfc886c482cd195b74281fe219570707`](https://github.com/NixOS/nixpkgs/commit/f2b7e8aacfc886c482cd195b74281fe219570707) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2b7e8aacfc886c482cd195b74281fe219570707..pull/597911/head))
Merge: [`98e1ea767769b5eaf74b1c33eae7b1ecdd2b62ef`](https://github.com/NixOS/nixpkgs/commit/98e1ea767769b5eaf74b1c33eae7b1ecdd2b62ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47529695927/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zx9q13v0884mjq55sjgm44d5scykk15f-python3.13-pysmarty2-0.10.3 \
  /nix/store/qx1941cf79j92l9lv1k891kacd66nng2-python3.13-pyiskra-0.1.29-dist \
  /nix/store/6pp88gpxigry7vzr3gp5q0as97sw1x49-python3.13-pymodbus-3.16.3-dist \
  /nix/store/r7i5vhpk05dajzbkyw3ndwskc9wrk1f7-python3.13-pymodbus-3.16.3 \
  /nix/store/2nn20fh7bgw37fmjg79mzcs6g05fqf7s-python3.13-python-dali-0.11 \
  /nix/store/icas8g861kvf6w1sw22i71x4lhh0bz4m-python3.13-neopool-modbus-4.15.0-dist \
  /nix/store/94wql46bpbjn30ca5irrl88p8bqabfz0-python3.13-neopool-modbus-4.15.0 \
  /nix/store/zs9vfmpb9a6nhjhdd9kl0diia9xdkb0w-python3.13-python-dali-0.11-dist \
  /nix/store/x9zcqh4fs2d1zbyzwkfwmknqb7m4srv2-python3.13-python-qube-heatpump-1.17.0 \
  /nix/store/p37ddgczag2zrm2c8ix172kdgcib62zi-python3.13-pyiskra-0.1.29 \
  /nix/store/qqkjx7xzzxs2zf0p8mhckkwh1s5513w1-python3.13-pysaunum-0.7.0-dist \
  /nix/store/r68yi4by6i28m8zz6wl9c2xkjv462bnl-python3.13-pysmarty2-0.10.3-dist \
  /nix/store/1c2gkkbkvjw0bsz7y8cqq68jq7h6n5hc-python3.13-pysaunum-0.7.0 \
  /nix/store/izssc3pkmchvqc9qzkjc4cq9jssbrlxk-python3.13-python-qube-heatpump-1.17.0-dist
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- python314Packages.neopool-modbus
- python314Packages.pyiskra
- python314Packages.pymodbus
- python314Packages.pysaunum
- python314Packages.pysmarty2
- python314Packages.python-dali
- python314Packages.python-qube-heatpump

  :white_check_mark: 7 packages built:

- python313Packages.neopool-modbus
- python313Packages.pyiskra
- python313Packages.pymodbus
- python313Packages.pysaunum
- python313Packages.pysmarty2
- python313Packages.python-dali
- python313Packages.python-qube-heatpump
