From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.govee-ble: 1.4.0 -> 1.5.2
Date: Fri, 30 Oct 2026 10:19:49 +0000
Message-ID: <566963.c6520362569@nixpkgs.nixlore.dev>
In-Reply-To: <566963@nixpkgs.nixlore.dev>
References: <566963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566963#issuecomment-6520362569
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 566963`
Commit: [`2137b35e73fa453bcf6050646f9b024d24f47c26`](https://github.com/NixOS/nixpkgs/commit/2137b35e73fa453bcf6050646f9b024d24f47c26) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2137b35e73fa453bcf6050646f9b024d24f47c26..pull/566963/head))
Merge: [`52a24d9b77282990d1b0e2d9e19d2f70b33e235d`](https://github.com/NixOS/nixpkgs/commit/52a24d9b77282990d1b0e2d9e19d2f70b33e235d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039621553/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kgl16qc853lccd67arc9qlh2zhy3wgyj-python3.14-govee-ble-1.5.2-dist \
  /nix/store/j4qh3msj4hh48sssczl2bbh8gjsvwpxa-python3.13-govee-ble-1.5.2 \
  /nix/store/lai3gi6pxddyz11l79i9pk03a1lfpkpp-python3.13-govee-ble-1.5.2-dist \
  /nix/store/x8pdzpgvwsywzf3rkbw1v8zx0z7p20rn-python3.14-govee-ble-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3j115garg41imzyrl85pca99wgyainnf-python3.13-govee-ble-1.5.2-dist \
  /nix/store/p82yg2qbdf6ff1spm7ygs1s05bh56kir-python3.14-govee-ble-1.5.2-dist \
  /nix/store/xqa35pclzmb0j9vfh9blkvk9d17ciggg-python3.13-govee-ble-1.5.2 \
  /nix/store/pc5qg6wx71l5hnyy0h2k02dwjl6s9hhg-python3.14-govee-ble-1.5.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.govee_ble

  :white_check_mark: 2 packages built:

- python314Packages.govee-ble
- python313Packages.govee-ble

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.govee_ble

  :white_check_mark: 2 packages built:

- python313Packages.govee-ble
- python314Packages.govee-ble
