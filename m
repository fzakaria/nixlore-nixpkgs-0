From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{casatools,casatasks}: 6.7.5.18 -> 6.7.6.14
Date: Thu, 13 Aug 2026 14:32:48 +0000
Message-ID: <552310.c5281822596@nixpkgs.nixlore.dev>
In-Reply-To: <552310@nixpkgs.nixlore.dev>
References: <552310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552310#issuecomment-5281822596
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552310`
Commit: [`4f1ba9c4987205617f2d490d34f6ad7dca7230b5`](https://github.com/NixOS/nixpkgs/commit/4f1ba9c4987205617f2d490d34f6ad7dca7230b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f1ba9c4987205617f2d490d34f6ad7dca7230b5..pull/552310/head))
Merge: [`e97b53313de16fa7e54f6869579adbbe10ee25de`](https://github.com/NixOS/nixpkgs/commit/e97b53313de16fa7e54f6869579adbbe10ee25de)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31708796311/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/21ah39spr27cvmll5gxkrllvkn8984rw-python3.14-casatools-6.7.6.14 \
  /nix/store/d6z85jvgkdvnvwkwkah5hyrcr2v5ai2q-python3.14-casatools-6.7.6.14-dist \
  /nix/store/fd4snlhw23x3kaaziamkdhdqb0mx2mqa-python3.13-casatools-6.7.6.14-dist \
  /nix/store/9zglf4jz6lgkdh5kbln1g72f03qw090i-python3.13-casatools-6.7.6.14
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1kdj9wj003wz34b00ym8zwlsc35rxp8g-python3.13-casatools-6.7.6.14 \
  /nix/store/ls0r4zla7qfd6pfl8qc7kax2abp3agmw-python3.14-casatools-6.7.6.14 \
  /nix/store/71ki25n1509pslb6ra2icvgyvgmys8b0-python3.13-casatools-6.7.6.14-dist \
  /nix/store/a7h8vayxjbi9nzdpxqisls4x9ba89b2z-python3.14-casatools-6.7.6.14-dist
```
---
### `x86_64-linux`
:x: 2 packages failed to build:

- python313Packages.casatasks
- python314Packages.casatasks
:white_check_mark: 2 packages built:

- python313Packages.casatools
- python314Packages.casatools

---
### `aarch64-linux`
:x: 2 packages failed to build:

- python313Packages.casatasks
- python314Packages.casatasks
:white_check_mark: 2 packages built:

- python313Packages.casatools
- python314Packages.casatools

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 4 packages still failing to build (also failed on master):

- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools
