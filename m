From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moonraker-api: 2.0.6 -> 4.0.0
Date: Sat, 31 Oct 2026 01:42:04 +0000
Message-ID: <531070.c6537320683@nixpkgs.nixlore.dev>
In-Reply-To: <531070@nixpkgs.nixlore.dev>
References: <531070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531070#issuecomment-6537320683
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 531070 --eval local`
Commit: [`d88d51df8f53a6119d03ae6c2f73845a852eb1f9`](https://github.com/NixOS/nixpkgs/commit/d88d51df8f53a6119d03ae6c2f73845a852eb1f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d88d51df8f53a6119d03ae6c2f73845a852eb1f9..pull/531070/head))
Merge: [`1599a9fcc8a8744ecc8d457281ed2724c9d6c7d5`](https://github.com/NixOS/nixpkgs/commit/1599a9fcc8a8744ecc8d457281ed2724c9d6c7d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41153427207/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czcm9svzwcwqj52hpdjz7mx157psir6y-python3.14-moonraker-api-4.0.0-dist \
  /nix/store/b2k0da8r62ycxw4sbschlahbvbbv52qj-python3.14-moonraker-api-4.0.0 \
  /nix/store/pgrdhdjkl1h1bbicr53hlwqdxvqnh1ah-python3.13-moonraker-api-4.0.0-dist \
  /nix/store/bxzl5x7fv72ah16d0jsb64z95glshyq5-python3.13-moonraker-api-4.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4wcnkri9hjjs8ha5dnzdcz2jadbz58rj-python3.14-moonraker-api-4.0.0-dist \
  /nix/store/avyl7v38bqwijr7m7zvskgfwkywg2zbp-python3.14-moonraker-api-4.0.0 \
  /nix/store/bb42h10lp5msxr1ivgvhqh3f5pmixny2-python3.13-moonraker-api-4.0.0 \
  /nix/store/nm65px1ksd1d89g71ndc09and51cj0bz-python3.13-moonraker-api-4.0.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- home-assistant-custom-components.moonraker

  :white_check_mark: 2 packages built:

- python313Packages.moonraker-api
- python314Packages.moonraker-api

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- home-assistant-custom-components.moonraker

  :white_check_mark: 2 packages built:

- python313Packages.moonraker-api
- python314Packages.moonraker-api

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.moonraker-api
- python314Packages.moonraker-api
