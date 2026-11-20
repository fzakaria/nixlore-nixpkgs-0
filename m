From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.knx-telegram-store: 0.15.2 -> 0.16.0
Date: Fri, 20 Nov 2026 22:53:38 +0000
Message-ID: <590365.c7052593624@nixpkgs.nixlore.dev>
In-Reply-To: <590365@nixpkgs.nixlore.dev>
References: <590365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590365#issuecomment-7052593624
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590365`
Commit: [`b172078c8dfa4cb929e8d9f699a64458ff9351dc`](https://github.com/NixOS/nixpkgs/commit/b172078c8dfa4cb929e8d9f699a64458ff9351dc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b172078c8dfa4cb929e8d9f699a64458ff9351dc..pull/590365/head))
Merge: [`8d5a512bc7d6826758969e35d401801594daeb2f`](https://github.com/NixOS/nixpkgs/commit/8d5a512bc7d6826758969e35d401801594daeb2f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44831228951/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fxpn8ap5ny7zv8mfmdrqq63i080mzkxw-python3.14-knx-telegram-store-0.16.0-dist \
  /nix/store/i70krcjjggchrvgyif01mgza3szmfdkq-python3.13-knx-telegram-store-0.16.0-dist \
  /nix/store/w4sq2bcap639h29ghggahwkf5wfcn528-python3.14-knx-telegram-store-0.16.0 \
  /nix/store/l07vma9pmm3cyl9y07vvffci11b8agmc-python3.13-knx-telegram-store-0.16.0 \
  /nix/store/22fdm5cy4wmnnk6pmjdp4ld1jxdyvgpw-homeassistant-test-knx-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/957nrykn70vf29w22gj94x7p70j69g4v-python3.13-knx-telegram-store-0.16.0-dist \
  /nix/store/khv3kqlysvp1k7g9a6jf477mrf09pb87-homeassistant-test-knx-2026.11.2 \
  /nix/store/sv7b5p9rz928ljc640xgzzf3d1s5ys18-python3.14-knx-telegram-store-0.16.0 \
  /nix/store/m5v62mnlyibpraajsk42yg8g4qxy4vlr-python3.14-knx-telegram-store-0.16.0-dist \
  /nix/store/iz43zbcikjmkkh0qcs4w4whv4vwsmg31-python3.13-knx-telegram-store-0.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lgqkaa14c15155zh3vywfpi9ahhbiydj-python3.13-knx-telegram-store-0.16.0 \
  /nix/store/sgdmyl2zzz3gl3i2hr95pf2asahkylqs-python3.13-knx-telegram-store-0.16.0-dist \
  /nix/store/z0n7k7rx4mqnkqibrwiiqk9694ihp3al-python3.14-knx-telegram-store-0.16.0 \
  /nix/store/5ddby1i7n7j94y4vl0frv6x40xpw7y0f-python3.14-knx-telegram-store-0.16.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.knx-telegram-store
- python313Packages.knx-telegram-store
- tests.home-assistant-components.knx

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.knx-telegram-store
- python313Packages.knx-telegram-store
- tests.home-assistant-components.knx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.knx-telegram-store
- python314Packages.knx-telegram-store
