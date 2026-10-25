From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-keyvault-secrets: 4.11.1 -> 4.12.0
Date: Sun, 25 Oct 2026 18:07:15 +0000
Message-ID: <511633.c6401241729@nixpkgs.nixlore.dev>
In-Reply-To: <511633@nixpkgs.nixlore.dev>
References: <511633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511633#issuecomment-6401241729
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 511633`
Commit: [`db2d75517d71688d929f3f47c53c3888a19f9b13`](https://github.com/NixOS/nixpkgs/commit/db2d75517d71688d929f3f47c53c3888a19f9b13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db2d75517d71688d929f3f47c53c3888a19f9b13..pull/511633/head))
Merge: [`7dcdbe88a259c66e9d2bd5509239613b50425508`](https://github.com/NixOS/nixpkgs/commit/7dcdbe88a259c66e9d2bd5509239613b50425508)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40212637463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7hr6438qs4lq3d9nsf1dhr7gbahx48nm-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/2q1hvj5svlhr3imzrp1h3pm64rl3zlif-python3.13-azure-keyvault-4.2.0 \
  /nix/store/xz2prmls3mr47y7d6bfyvmm1il07fgnl-python3.14-azure-keyvault-secrets-4.11.3-dist \
  /nix/store/5wmskd2q0ma0wfk2pqac22rk3jknl9fh-python3.13-azure-keyvault-secrets-4.11.3 \
  /nix/store/a7wpvdgfqylvg9d3zg0yk1i9f4wvwxab-python3.14-azure-keyvault-secrets-4.11.3 \
  /nix/store/8qh3635c28khbzj9y62absx7109lkx9x-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/8m78rx8cza18six6dax3ds1x5hkvpn76-python3.14-litellm-1.106.2 \
  /nix/store/vz9i2b97d8jy5vfldjfbmda1ib265bds-python3.14-litellm-1.106.2-dist \
  /nix/store/q3lqn1f1d1i2ksmj887qb8h758ylwh0c-python3.13-azure-keyvault-secrets-4.11.3-dist \
  /nix/store/6q383dwg5ap1vg5qj187mm78nqvvy4zb-azurefox-1.5.0 \
  /nix/store/d009q7kyprj6wy340fcalsbxifljyyk0-python3.14-azure-keyvault-4.2.0 \
  /nix/store/78sjfh5c1ybcal3siczpqkmz2scf7q1n-azurefox-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r68cwhj5xswv85g4kvml3c7njyc9z6vd-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/5cczljgn4l1y3pk1mqycflv23m75jqxx-azurefox-1.5.0-dist \
  /nix/store/k5778qmqws8v6xkj99ynyskpqj6kpa12-python3.14-azure-keyvault-secrets-4.11.3 \
  /nix/store/pxjd2pnb53m4247nxa6cy2vsyvzy89zz-azurefox-1.5.0 \
  /nix/store/aq7x0n1fg8wiway9myyqga900mnnr5xk-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/y4xpq16f27bmjkb3068cv95dgzvq6r5c-python3.13-azure-keyvault-secrets-4.11.3-dist \
  /nix/store/h7l70x0bv2yl9lva8hbkdjv0a7qw2sxm-python3.14-azure-keyvault-secrets-4.11.3-dist \
  /nix/store/70vd1ilwqw26xk4rc21j7xbvmdfj91qy-python3.13-azure-keyvault-4.2.0 \
  /nix/store/vd9icfzs8z9jr1kga2akv21ndrl0gali-python3.13-azure-keyvault-secrets-4.11.3 \
  /nix/store/rnn3c3khccwqxs7lzd532vg38k44i093-python3.14-azure-keyvault-4.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/04ygcgqldrp7j4l1p1w0r8azb5jbcvzq-azurefox-1.5.0 \
  /nix/store/mcdd6ydhwzdx4m0f7px136g29iy5r3p6-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/ngpg0jacadvz1yhm6cq6jwsdshfh54dq-python3.13-azure-keyvault-secrets-4.11.3-dist \
  /nix/store/5hfly36kdblxkznws6gr4da0qqbzsd6f-python3.13-azure-keyvault-secrets-4.11.3 \
  /nix/store/lblcay6yh2c95zbdri3fbmbvkagacclj-python3.14-litellm-1.106.2-dist \
  /nix/store/hd5as7fjh8i4bhp95a8810l447zzr4dw-python3.14-azure-keyvault-secrets-4.11.3-dist \
  /nix/store/kzfj8yrvmkk703v3c6q7h3p1f465pnbd-python3.14-azure-keyvault-4.2.0 \
  /nix/store/8ad255dv1rsm7zbp8523ipp8jddd0gv0-python3.13-azure-keyvault-4.2.0 \
  /nix/store/bfsan2awkrmym4s7vy1vadrncy82msf8-python3.14-litellm-1.106.2 \
  /nix/store/vs8npsjdrwxv4fl0ciaybprfpfyv64pr-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/mj9lsc3az46d6z9w2k7vyribyryxapw5-python3.14-azure-keyvault-secrets-4.11.3 \
  /nix/store/7zn65b99y4bcy6ari5savzjhncrk438w-azurefox-1.5.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.msticpy
- python313Packages.msticpy

  :white_check_mark: 6 packages built:

- python313Packages.azure-keyvault
- python313Packages.azure-keyvault-secrets
- azurefox
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-secrets
- litellm

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- litellm
- python313Packages.msticpy
- python314Packages.msticpy

  :white_check_mark: 5 packages built:

- python313Packages.azure-keyvault
- python313Packages.azure-keyvault-secrets
- azurefox
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-secrets

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.msticpy
- python314Packages.msticpy

  :white_check_mark: 6 packages built:

- azurefox
- litellm
- python313Packages.azure-keyvault
- python313Packages.azure-keyvault-secrets
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-secrets
