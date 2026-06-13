From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytrydan: 1.0.1 -> 1.0.2
Date: Sat, 13 Jun 2026 14:37:24 +0000
Message-ID: <531368.c4698821975@nixpkgs.nixlore.dev>
In-Reply-To: <531368@nixpkgs.nixlore.dev>
References: <531368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531368#issuecomment-4698821975
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531368`
Commit: [`47868112099af99f34249a162aaf9ce611196bef`](https://github.com/NixOS/nixpkgs/commit/47868112099af99f34249a162aaf9ce611196bef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47868112099af99f34249a162aaf9ce611196bef..pull/531368/head))
Merge: [`b0d1cc2b68a7c400c821b4df921ab0232f9dd873`](https://github.com/NixOS/nixpkgs/commit/b0d1cc2b68a7c400c821b4df921ab0232f9dd873)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27469569219/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lw6h314vmnn01rbrrnz6r312rcfy1dmw-python3.14-pytrydan-1.0.2-dist \
  /nix/store/kjd4fy57kn6804bg9x9b2irg4kbn3iwn-homeassistant-test-v2c-2026.6.2 \
  /nix/store/4q31lvbml8s3qjwv1nr064dflywr0fq6-python3.14-pytrydan-1.0.2 \
  /nix/store/93qsvvkk4q04h4xvgc2ap26rzlgxqdh4-python3.13-pytrydan-1.0.2 \
  /nix/store/70nqvcznncd9irmzgpzrg0698lpljis6-python3.13-pytrydan-1.0.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/375abfdbzrpjx1m0hy5rhgxlzzbm3641-homeassistant-test-v2c-2026.6.2 \
  /nix/store/plv06r9yrv1x34il2mlgaid1ryvgcn2i-python3.13-pytrydan-1.0.2 \
  /nix/store/b58xcrpsq45v22iv03bzijxkk87pcgn7-python3.14-pytrydan-1.0.2-dist \
  /nix/store/25vjqhz4jkq36mk3qglcch2m62inbm3r-python3.13-pytrydan-1.0.2-dist \
  /nix/store/ngc1w0qxh787fk94x9n4cwg9kvarzd26-python3.14-pytrydan-1.0.2
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xq3653zbrvks9kwqcq1gsxa05y0rzakd-python3.13-pytrydan-1.0.2-dist \
  /nix/store/axc5q82w12z2rcr52cmaqxf482pm6iv2-python3.14-pytrydan-1.0.2-dist \
  /nix/store/21a6k1f9m8yydfk62r0g1yhs18hxrxq5-python3.14-pytrydan-1.0.2 \
  /nix/store/psg2l7a5z43xrn5465g8blydn7na06xg-python3.13-pytrydan-1.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kh6ays3qhnxxdhrrq5jkflm71lsgr7kx-python3.14-pytrydan-1.0.2 \
  /nix/store/i8larjkcvz7sh71mzkr3bsr4qg8wi8vz-python3.14-pytrydan-1.0.2-dist \
  /nix/store/q4myrklfmq1vrs5r0iivn9za902yhc91-python3.13-pytrydan-1.0.2-dist \
  /nix/store/jb4fmbvslyqp5d7wnr1x59pf7ksbbbyz-python3.13-pytrydan-1.0.2
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.pytrydan
- python314Packages.pytrydan
- tests.home-assistant-components.v2c

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.pytrydan
- python314Packages.pytrydan
- tests.home-assistant-components.v2c

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pytrydan
- python314Packages.pytrydan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.pytrydan
- python314Packages.pytrydan
