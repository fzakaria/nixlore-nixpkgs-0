From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zcbor: fix build with cbor2 6
Date: Mon, 16 Nov 2026 01:30:36 +0000
Message-ID: <588833.c6904827426@nixpkgs.nixlore.dev>
In-Reply-To: <588833@nixpkgs.nixlore.dev>
References: <588833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588833#issuecomment-6904827426
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 588833`
Commit: [`cf1957d8e9c1e7394853e2d78a7c3021dc9541da`](https://github.com/NixOS/nixpkgs/commit/cf1957d8e9c1e7394853e2d78a7c3021dc9541da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf1957d8e9c1e7394853e2d78a7c3021dc9541da..pull/588833/head))
Merge: [`4b597d2bf752942e127697675eedffdcebb9aec8`](https://github.com/NixOS/nixpkgs/commit/4b597d2bf752942e127697675eedffdcebb9aec8)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/43786245173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/hds6kl5ww7k0a7wz67gss93qvwdxkkrh-python3.13-zcbor-0.9.1-dist \
  /nix/store/db3jzgb5nzg3kmbblm0hrnhv61scf0g3-python3.14-zcbor-0.9.1 \
  /nix/store/nwkzf500x6a7zr0p4kw60y5js4d06qhx-python3.14-zcbor-0.9.1-dist \
  /nix/store/s7k6m3l9avj1ya5d6rc6qiivdp4zyjy0-python3.13-zcbor-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/2a63f7naf6h61aj631wal1zifjj0lamc-python3.14-zcbor-0.9.1 \
  /nix/store/iv0r2wv6khibhanbyy14fnl8zfvhqm1c-python3.13-zcbor-0.9.1-dist \
  /nix/store/fpjizqcfflh0blp46r32804j3gr4qzxg-python3.13-zcbor-0.9.1 \
  /nix/store/sn3vasq15imqk3l3rrli3pplhbc3nirh-python3.14-zcbor-0.9.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/8ph3cl11qv4xpwzbimbgvvji3f48bl96-python3.13-zcbor-0.9.1-dist \
  /nix/store/414jp6gf15kr5hnhdc1nnfrcsf9gn9dz-python3.14-zcbor-0.9.1 \
  /nix/store/c28mkpcdxl2314kwx4rlymbxsx9bm47c-python3.14-zcbor-0.9.1-dist \
  /nix/store/g41jq0dq4lx4h2qv3ayz61rlkrfm7fha-python3.13-zcbor-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.zcbor
- python314Packages.zcbor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.zcbor
- python313Packages.zcbor

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.zcbor
- python314Packages.zcbor
