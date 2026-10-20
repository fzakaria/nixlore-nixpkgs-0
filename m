From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.airgradient: 0.10.0 -> 0.11.0
Date: Tue, 20 Oct 2026 04:17:17 +0000
Message-ID: <574952.c6283261864@nixpkgs.nixlore.dev>
In-Reply-To: <574952@nixpkgs.nixlore.dev>
References: <574952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574952#issuecomment-6283261864
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574952`
Commit: [`4448eeaf8893e867be4ed0bb055ff3bb6b3b6780`](https://github.com/NixOS/nixpkgs/commit/4448eeaf8893e867be4ed0bb055ff3bb6b3b6780) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4448eeaf8893e867be4ed0bb055ff3bb6b3b6780..pull/574952/head))
Merge: [`806be79a8c520e86d5e396b971ce2a55848583d5`](https://github.com/NixOS/nixpkgs/commit/806be79a8c520e86d5e396b971ce2a55848583d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39367120095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rgbdyl0vjiskp9h6sy131drv98v5rhr6-python3.13-airgradient-0.11.0-dist \
  /nix/store/dnyahwg2dm819v715yx0m4sfrgn71bx7-python3.13-airgradient-0.11.0 \
  /nix/store/shpw1hkr10q0xpgp11gf5fa3l4hqxvqi-python3.14-airgradient-0.11.0-dist \
  /nix/store/prs3i2gm85pwhlyjd7f4p9s8klrcqlzs-python3.14-airgradient-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mwcwkr3q2byp1gajzyjz8p3ji4j4nfhm-python3.14-airgradient-0.11.0 \
  /nix/store/fbljg5wqlqc4kx64p3pkxjsx1k2nfgld-python3.13-airgradient-0.11.0 \
  /nix/store/x4yjz0mj29w65lra541zmzirvzn114zr-python3.14-airgradient-0.11.0-dist \
  /nix/store/y1cw0i1cwwp2sqkm4snv443k2li2rbik-python3.13-airgradient-0.11.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2n5j45dcy4jjmq02p9cq2dzw6v5dhiil-python3.14-airgradient-0.11.0-dist \
  /nix/store/d6kjvfxnnzk76hbvm5syw33hp5hjd4hj-python3.13-airgradient-0.11.0-dist \
  /nix/store/s1g35561jcds4bsxbfd5mkswhp8i4sh9-python3.14-airgradient-0.11.0 \
  /nix/store/bxvvglscv3wzh48cfsgs4pjy8mxx9yra-python3.13-airgradient-0.11.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airgradient

  :white_check_mark: 2 packages built:

- python314Packages.airgradient
- python313Packages.airgradient

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.airgradient

  :white_check_mark: 2 packages built:

- python314Packages.airgradient
- python313Packages.airgradient

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.airgradient
- python314Packages.airgradient
