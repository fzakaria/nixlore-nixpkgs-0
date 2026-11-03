From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lifx-emulator-core: 3.15.0 -> 3.15.2
Date: Tue, 03 Nov 2026 08:41:48 +0000
Message-ID: <581697.c6599146888@nixpkgs.nixlore.dev>
In-Reply-To: <581697@nixpkgs.nixlore.dev>
References: <581697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581697#issuecomment-6599146888
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581697`
Commit: [`dcb7d3717baa9098bb6ed8ec055a634648d3c3e5`](https://github.com/NixOS/nixpkgs/commit/dcb7d3717baa9098bb6ed8ec055a634648d3c3e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcb7d3717baa9098bb6ed8ec055a634648d3c3e5..pull/581697/head))
Merge: [`942d2e03c4a6bb0896c8e3c9d10bf088158b86bd`](https://github.com/NixOS/nixpkgs/commit/942d2e03c4a6bb0896c8e3c9d10bf088158b86bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41602597622/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rfn2aya3fdd0mwkq2z4v0f9v3n7s8vv-python3.13-lifx-emulator-core-3.15.0-dist \
  /nix/store/5f9qqmdn4swi6vc4k40dkkq0cnwr2pa3-python3.14-lifx-emulator-core-3.15.0-dist \
  /nix/store/4qd7c180mpwspflsmc2qh6s90sxgn085-python3.13-lifx-emulator-core-3.15.0 \
  /nix/store/9798hx5ni278g11qz21pg9cdwdrl8103-python3.14-lifx-emulator-core-3.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50rjhgy22ppb26nq3gmywzjvs30537na-python3.14-lifx-emulator-core-3.15.0 \
  /nix/store/rlh1r7m78y3szl9fmzpf7gp5isvha1pq-python3.13-lifx-emulator-core-3.15.0 \
  /nix/store/rswkwqssw31ns9l6rskgi6nkcbday0yn-python3.14-lifx-emulator-core-3.15.0-dist \
  /nix/store/mqdbjwr5vfvvs9kn2a54m1l5hysq02ds-python3.13-lifx-emulator-core-3.15.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51112imym11vcl7c6j7d1chgscp05z6r-python3.14-lifx-emulator-core-3.15.0-dist \
  /nix/store/3m6qhfkja8v1jmwjxqzrxajasgrs1b5d-python3.13-lifx-emulator-core-3.15.0-dist \
  /nix/store/yq0kvn4js623prj4vjlmxxfnava1izwg-python3.14-lifx-emulator-core-3.15.0 \
  /nix/store/8wy9dbys26c4asbgl8kpdlz19ybavzyq-python3.13-lifx-emulator-core-3.15.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.lifx-async
- python314Packages.lifx-async
- ledfx
- tests.home-assistant-components.lifx

  :white_check_mark: 2 packages built:

- python313Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.lifx-async
- python314Packages.lifx-async
- ledfx
- tests.home-assistant-components.lifx

  :white_check_mark: 2 packages built:

- python313Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.lifx-async
- python314Packages.lifx-async

  :white_check_mark: 2 packages built:

- python313Packages.lifx-emulator-core
- python314Packages.lifx-emulator-core
