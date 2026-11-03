From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-fullykiosk: 0.0.16 -> 0.0.17
Date: Tue, 03 Nov 2026 05:22:40 +0000
Message-ID: <582448.c6596150950@nixpkgs.nixlore.dev>
In-Reply-To: <582448@nixpkgs.nixlore.dev>
References: <582448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582448#issuecomment-6596150950
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582448`
Commit: [`6eef488baa83006db421d09918446c3b2c17e730`](https://github.com/NixOS/nixpkgs/commit/6eef488baa83006db421d09918446c3b2c17e730) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6eef488baa83006db421d09918446c3b2c17e730..pull/582448/head))
Merge: [`45d85672f36ed8a690ae55c649688af5de7b9d86`](https://github.com/NixOS/nixpkgs/commit/45d85672f36ed8a690ae55c649688af5de7b9d86)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41576183376/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kqhr9xp9hmhkhf6yr6ss701wbdwgqjqh-homeassistant-test-fully_kiosk-2026.10.4 \
  /nix/store/12vcwlnwi78jxx7yn9wm0hwd2alqyrp6-python3.14-python-fullykiosk-0.0.17 \
  /nix/store/4d7cg6x00zlynbphi4fdzx3bbdy1fdkk-python3.13-python-fullykiosk-0.0.17 \
  /nix/store/x16cy4vx0zif6c1f6dfk55p662dj43ya-music-assistant-2.10.8 \
  /nix/store/fvkpyp6vardg7p3v1d4fa21waqpx8fv2-python3.13-python-fullykiosk-0.0.17-dist \
  /nix/store/m315g0j31vdki20j7r0fq95qsq4i0sqy-python3.14-python-fullykiosk-0.0.17-dist \
  /nix/store/dn646wz5h4sklcy5n58di8rgap65929c-music-assistant-2.10.8-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blgqsxl39h9ascy3sa7knfwbkw174b6y-music-assistant-2.10.8-dist \
  /nix/store/06k9jwikifymsrwqiy9v3a3150i8cqqf-python3.13-python-fullykiosk-0.0.17-dist \
  /nix/store/1bimvksdncmnynnp99s2nzd4x54j2ws3-python3.14-python-fullykiosk-0.0.17-dist \
  /nix/store/66g9asvkb3p9qsh3hpay471f26k2w5b4-python3.13-python-fullykiosk-0.0.17 \
  /nix/store/ab5g43pylvk1r8n25wi3ncbx7win6xkh-python3.14-python-fullykiosk-0.0.17 \
  /nix/store/di1k5k1zcb7pxmy9a7wpccjh8c1ifi2q-homeassistant-test-fully_kiosk-2026.10.4 \
  /nix/store/lrv5nrgwaws2d2ymrs9zm1hwqq72amdn-music-assistant-2.10.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7prgaqpmrmalj0ajsy8h3krvdgdnbbh1-python3.14-python-fullykiosk-0.0.17-dist \
  /nix/store/fbcffk3dnkzdykjazvjygxqrhhrzr7n3-python3.13-python-fullykiosk-0.0.17 \
  /nix/store/vnzl25b9rchf3mwfkbi4nprj4gxn58wh-python3.13-python-fullykiosk-0.0.17-dist \
  /nix/store/aaf1s2mvxnxmhim95k89ma4y549iwmn9-python3.14-python-fullykiosk-0.0.17
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.python-fullykiosk
- python313Packages.python-fullykiosk
- tests.home-assistant-components.fully_kiosk
- music-assistant

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-fullykiosk
- python314Packages.python-fullykiosk
- tests.home-assistant-components.fully_kiosk
- music-assistant

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-fullykiosk
- python314Packages.python-fullykiosk
