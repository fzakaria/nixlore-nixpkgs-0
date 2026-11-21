From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.epaper-dithering: 6.1.1 -> 7.0.1
Date: Sat, 21 Nov 2026 23:53:50 +0000
Message-ID: <591066.c7071175778@nixpkgs.nixlore.dev>
In-Reply-To: <591066@nixpkgs.nixlore.dev>
References: <591066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591066#issuecomment-7071175778
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591066`
Commit: [`8fff008ee1d4a3b4e9ca8b03df8d15374b9c987b`](https://github.com/NixOS/nixpkgs/commit/8fff008ee1d4a3b4e9ca8b03df8d15374b9c987b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8fff008ee1d4a3b4e9ca8b03df8d15374b9c987b..pull/591066/head))
Merge: [`602b8ce057771d0f813105b03efd5325c7384947`](https://github.com/NixOS/nixpkgs/commit/602b8ce057771d0f813105b03efd5325c7384947)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44962994601/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/50pv9q8pmzz6vk1m10im39w1avjnybwv-python3.13-epaper-dithering-7.0.1-dist \
  /nix/store/plsl9xq0zkamz5xfhrxmpmsc8w02pa6a-python3.14-epaper-dithering-7.0.1-dist \
  /nix/store/l03sb80z0cyvaqisb2h74k43x3wyn9w2-python3.13-epaper-dithering-7.0.1 \
  /nix/store/5hj8kcpa09w47gjz888550pydflhzqbl-python3.14-epaper-dithering-7.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jj45r4f3drl1zbk1f2wzkdyr27jgmz4m-python3.14-epaper-dithering-7.0.1-dist \
  /nix/store/rw061aman92hq5n6081s6a2zxh4pv665-python3.13-epaper-dithering-7.0.1 \
  /nix/store/n0yj5jv7acgs1m86biwv5bi9ni1rxbcg-python3.14-epaper-dithering-7.0.1 \
  /nix/store/681mz5cfnbsxais7jm8vh62cqkxfrslw-python3.13-epaper-dithering-7.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ryv3sidppisdzpf4dn8p95sz8yp5w3g-python3.13-epaper-dithering-7.0.1-dist \
  /nix/store/c7cxb80rggj3wzvif43p27f56wl8mi3l-python3.13-epaper-dithering-7.0.1 \
  /nix/store/hmcs7hi7m57p8kfipq3a9sin4z8q7p59-python3.14-epaper-dithering-7.0.1-dist \
  /nix/store/j2my5dmh9ajnf2gjcmclwq7plr7bvv52-python3.14-epaper-dithering-7.0.1
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.py-opendisplay
- python313Packages.py-opendisplay
- tests.home-assistant-components.opendisplay
- home-assistant-custom-components.opendisplay

  :white_check_mark: 2 packages built:

- python313Packages.epaper-dithering
- python314Packages.epaper-dithering

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.py-opendisplay
- python313Packages.py-opendisplay
- tests.home-assistant-components.opendisplay
- home-assistant-custom-components.opendisplay

  :white_check_mark: 2 packages built:

- python313Packages.epaper-dithering
- python314Packages.epaper-dithering

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.py-opendisplay
- python314Packages.py-opendisplay

  :white_check_mark: 2 packages built:

- python313Packages.epaper-dithering
- python314Packages.epaper-dithering
