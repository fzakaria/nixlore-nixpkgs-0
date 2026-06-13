From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asana: 5.2.4 -> 5.5.1
Date: Sat, 13 Jun 2026 15:08:10 +0000
Message-ID: <531344.c4698897611@nixpkgs.nixlore.dev>
In-Reply-To: <531344@nixpkgs.nixlore.dev>
References: <531344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531344#issuecomment-4698897611
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531344`
Commit: [`58807d5d1a97013deb850c5002a433d6169217bd`](https://github.com/NixOS/nixpkgs/commit/58807d5d1a97013deb850c5002a433d6169217bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58807d5d1a97013deb850c5002a433d6169217bd..pull/531344/head))
Merge: [`cd3d2f5f13af0d977dd0be142e51bb466e6ddfff`](https://github.com/NixOS/nixpkgs/commit/cd3d2f5f13af0d977dd0be142e51bb466e6ddfff)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27470304868/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nnvn1lvlj0zl5l5f2xs79zqj6id0xm9n-python3.14-asana-5.2.5 \
  /nix/store/i7yv0nvkw942bza273gpw3irh3wm6zgp-python3.14-asana-5.2.5-dist \
  /nix/store/abdmlf67623q42rzig6g6kzrcrczxxfi-python3.13-asana-5.2.5-dist \
  /nix/store/hkqymzvh1yhjy5bzy7axlvr4m1ydiwfk-python3.13-asana-5.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9znrp3nc8nk34zxifx82gfv2y05sjpls-python3.13-asana-5.2.5 \
  /nix/store/irmpk3s9129k5xgqidvrpdnjrvm5c2vn-python3.13-asana-5.2.5-dist \
  /nix/store/8r9bz38pwqgi92v5171s09f9fiiaw9ky-python3.14-asana-5.2.5-dist \
  /nix/store/k5kxpjl7fhwc9c9hl7ig239n2g2n4fbb-python3.14-asana-5.2.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9yw11i67518c0szhzmkny6zf2hp4hy9k-python3.14-asana-5.2.5 \
  /nix/store/90fnygplvilfgllnw2226n6h68i82iqg-python3.13-asana-5.2.5 \
  /nix/store/jmcl9s381sxscjvybdby646sd1jrgs60-python3.14-asana-5.2.5-dist \
  /nix/store/wal3w0bz2vknk1ir86jpb98q2k4gzclq-python3.13-asana-5.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nv8rrmz5k89v4qvh6mq7lmkrqvpjck2p-python3.14-asana-5.2.5 \
  /nix/store/p7b02vfmcz0hy5knafnf4ivh8n8vbq82-python3.14-asana-5.2.5-dist \
  /nix/store/5lbvh80nf29ld77sx31m2qw9g9b30vy8-python3.13-asana-5.2.5-dist \
  /nix/store/39lv1w7p7gmrs4g5fj1mg0j5z1idmv7s-python3.13-asana-5.2.5
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.asana
- python314Packages.asana

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.asana
- python314Packages.asana

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.asana
- python314Packages.asana

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.asana
- python314Packages.asana
