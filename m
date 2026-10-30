From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudachidict: 20260428 -> 20261015
Date: Fri, 30 Oct 2026 13:31:42 +0000
Message-ID: <578685.c6524041393@nixpkgs.nixlore.dev>
In-Reply-To: <578685@nixpkgs.nixlore.dev>
References: <578685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578685#issuecomment-6524041393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578685`
Commit: [`79d0160ffb6705a53a98f19965f202908724aaea`](https://github.com/NixOS/nixpkgs/commit/79d0160ffb6705a53a98f19965f202908724aaea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79d0160ffb6705a53a98f19965f202908724aaea..pull/578685/head))
Merge: [`632bded576c2811b26c167721636ecfda89ec0ea`](https://github.com/NixOS/nixpkgs/commit/632bded576c2811b26c167721636ecfda89ec0ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41054811146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbbn80rzks3qs11nakj38qs095iy8rky-sudachi-rs-0.6.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ng0adh1mggsm36w1814zs2j4802f846-sudachi-rs-0.6.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bq3vcyi55scyv0vplvdkgcs2w70xhv65-sudachi-rs-0.6.11
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- piper-tts
- calibre
- python314Packages.pyopenjtalk-plus
- unbook
- wyoming-piper
- python313Packages.pyopenjtalk-plus
- convertx

  :white_check_mark: 1 package built:

- sudachi-rs

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- piper-tts
- calibre
- python314Packages.pyopenjtalk-plus
- unbook
- wyoming-piper
- python313Packages.pyopenjtalk-plus
- convertx

  :white_check_mark: 1 package built:

- sudachi-rs

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- piper-tts
- python313Packages.pyopenjtalk-plus
- python314Packages.pyopenjtalk-plus
- wyoming-piper

  :white_check_mark: 1 package built:

- sudachi-rs
