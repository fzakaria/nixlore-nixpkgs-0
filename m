From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.msrplib: init at 0.20.1-unstable-2021-06-01
Date: Sun, 03 Aug 2025 16:51:27 +0000
Message-ID: <428904.c3148548184@nixpkgs.nixlore.dev>
In-Reply-To: <428904@nixpkgs.nixlore.dev>
References: <428904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428904#issuecomment-3148548184
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428904`

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/16707238699

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428904-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ljx2r2y22897z3lias303ivh7ahwwajf-python3.12-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/mfwfvx1nlaapz35bbwgic0qpdbpaah2z-python3.12-msrplib-0.20.1-unstable-2021-06-01-dist \
  /nix/store/rsiwhl5s6r7n683sh9na8mvkh5pmzdxx-python3.13-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/6y8g6apvnflid9mblfmpkarwscrmlhhm-python3.13-msrplib-0.20.1-unstable-2021-06-01-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-428904-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/gffqz8zqrq038vazkm117vycs54697yc-python3.12-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/gk77jrsard4y0vsd0rlvyx0wn22p5qsq-python3.12-msrplib-0.20.1-unstable-2021-06-01-dist \
  /nix/store/lrsrdn8j11vj15vas1mzkhpk1k3yfpp7-python3.13-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/6ab169gs750h2mx6qj1jkdlgbja9d2ac-python3.13-msrplib-0.20.1-unstable-2021-06-01-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428904-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/779biwqkkld61m7bz8qka30wvd38zl9k-python3.12-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/m7gh2939401ackjsyx4rgl1sgln6ry2q-python3.12-msrplib-0.20.1-unstable-2021-06-01-dist \
  /nix/store/mspzpv779m91xmhq03xbv0q7jsdx85rq-python3.13-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/xgayppp4gql8w5f6msgxjk3s8zrzndbc-python3.13-msrplib-0.20.1-unstable-2021-06-01-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-428904-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kdgcw8qslgg2hbkzhm53m5p2fi5kw9dw-python3.12-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/21sbqa1rngsavc14phycrqnlk53y1vp0-python3.12-msrplib-0.20.1-unstable-2021-06-01-dist \
  /nix/store/x1rxrv8l10bpsw20qhf1rngb009dga44-python3.13-msrplib-0.20.1-unstable-2021-06-01 \
  /nix/store/sgnwz0lz2dl4lmylzqqvzw0f369im93i-python3.13-msrplib-0.20.1-unstable-2021-06-01-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.msrplib
- python312Packages.msrplib.dist
- python313Packages.msrplib
- python313Packages.msrplib.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.msrplib
- python312Packages.msrplib.dist
- python313Packages.msrplib
- python313Packages.msrplib.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.msrplib
- python312Packages.msrplib.dist
- python313Packages.msrplib
- python313Packages.msrplib.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.msrplib
- python312Packages.msrplib.dist
- python313Packages.msrplib
- python313Packages.msrplib.dist
