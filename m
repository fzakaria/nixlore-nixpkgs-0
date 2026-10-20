From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-synologydsm-api: 2.10.4 -> 2.11.1
Date: Tue, 20 Oct 2026 11:09:16 +0000
Message-ID: <573789.c6289504992@nixpkgs.nixlore.dev>
In-Reply-To: <573789@nixpkgs.nixlore.dev>
References: <573789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573789#issuecomment-6289504992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573789`
Commit: [`be26789fcadf59f16d08b6b9cad740160e645216`](https://github.com/NixOS/nixpkgs/commit/be26789fcadf59f16d08b6b9cad740160e645216) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be26789fcadf59f16d08b6b9cad740160e645216..pull/573789/head))
Merge: [`6937dbcb1fa55bd0971e3473cc2f59752f5cdbf4`](https://github.com/NixOS/nixpkgs/commit/6937dbcb1fa55bd0971e3473cc2f59752f5cdbf4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39411752440/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/my07g5gpf20c2462hw5693kwg59vawzc-python3.13-py-synologydsm-api-2.11.0-dist \
  /nix/store/f5c8nlqmkw2sdy9xkjx616sf6xya6ycw-homeassistant-test-synology_dsm-2026.10.2 \
  /nix/store/g0y3yijrbpjkp5yiw60gpminhkdy6a2a-python3.13-py-synologydsm-api-2.11.0 \
  /nix/store/11hhks3sfm0b012q5ih54gqwwqyh4s2m-python3.14-py-synologydsm-api-2.11.0-dist \
  /nix/store/mpbhim2n4wnp8k9h8zzbm9d9wspd1svr-python3.14-py-synologydsm-api-2.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7yrl2lai9jkidwzs8lik4jyd3dr07m4s-python3.13-py-synologydsm-api-2.11.0 \
  /nix/store/s05hvdih4c9mfqn07ahdvay7yk52ggsj-python3.13-py-synologydsm-api-2.11.0-dist \
  /nix/store/f8jfvgp580kkvimiyxz9p8rnj6a7wlc2-python3.14-py-synologydsm-api-2.11.0 \
  /nix/store/hc3k94wi15w8v3aakaa476j6dkz217jv-python3.14-py-synologydsm-api-2.11.0-dist \
  /nix/store/d420nmpif5bfdk1xk7xrzgnzx9wn3za8-homeassistant-test-synology_dsm-2026.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g1sv4sxagspl9xfgnab6ysgkx1h5d02c-python3.13-py-synologydsm-api-2.11.0-dist \
  /nix/store/w7rj3y4mn32p3x97ngbghjqm599x57zb-python3.14-py-synologydsm-api-2.11.0-dist \
  /nix/store/90qvdj1zcr11bkjv8qfzkmw779n9mv46-python3.13-py-synologydsm-api-2.11.0 \
  /nix/store/nvcwb6sbn53j6njzbw8l9fgfvna9inib-python3.14-py-synologydsm-api-2.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
- tests.home-assistant-components.synology_dsm

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
- tests.home-assistant-components.synology_dsm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.py-synologydsm-api
- python314Packages.py-synologydsm-api
