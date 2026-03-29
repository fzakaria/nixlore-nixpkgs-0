From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hueble: 2.1.1 -> 2.2.0
Date: Sun, 29 Mar 2026 03:24:47 +0000
Message-ID: <504187.c4149330939@nixpkgs.nixlore.dev>
In-Reply-To: <504187@nixpkgs.nixlore.dev>
References: <504187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504187#issuecomment-4149330939
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504187`
Commit: [`9a40c93398a31c0efd731dfe8c410416161a8567`](https://github.com/NixOS/nixpkgs/commit/9a40c93398a31c0efd731dfe8c410416161a8567) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9a40c93398a31c0efd731dfe8c410416161a8567..pull/504187/head))
Merge: [`dc58162a903e17d1ba05124682b96cb3fa2e9541`](https://github.com/NixOS/nixpkgs/commit/dc58162a903e17d1ba05124682b96cb3fa2e9541)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23700298940

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504187-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mybqa6738aa545vmrwpr1r44ax95lmbm-python3.13-hueble-2.2.0 \
  /nix/store/1f3rpvf4myn4jyx3nghg1iv33xalpyj0-python3.13-hueble-2.2.0-dist \
  /nix/store/2n7wclrbwinpkrck7gfls618ppqrv3vn-python3.14-hueble-2.2.0 \
  /nix/store/dizfcp7pnsyc81wqwazn3ylbfrvmmafp-python3.14-hueble-2.2.0-dist \
  /nix/store/ywpmb55wsrr8n0nn4vh9nmv2245ysfhi-homeassistant-test-hue_ble-2026.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504187-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gpip47n5h3slg7468cm8qvyipz53kf1w-python3.13-hueble-2.2.0 \
  /nix/store/y4mkms8j4wwk7srq16xjcydys9373rv1-python3.13-hueble-2.2.0-dist \
  /nix/store/b38l8j2v2pv9rxp2wbx30np00sxncbm6-python3.14-hueble-2.2.0 \
  /nix/store/ixglsnpzmh1j7ddwvcq9fp4qx4qrawzm-python3.14-hueble-2.2.0-dist \
  /nix/store/3qqs5j9bnz1zflgakw59n5rkg27mv5m4-homeassistant-test-hue_ble-2026.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.hueble
- python313Packages.hueble.dist
- python314Packages.hueble
- python314Packages.hueble.dist
- tests.home-assistant-component-tests.hue_ble

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.hueble
- python313Packages.hueble.dist
- python314Packages.hueble
- python314Packages.hueble.dist
- tests.home-assistant-component-tests.hue_ble

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python313Packages.hueble
- python313Packages.hueble.dist
- python314Packages.hueble
- python314Packages.hueble.dist

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python313Packages.hueble
- python313Packages.hueble.dist
- python314Packages.hueble
- python314Packages.hueble.dist
