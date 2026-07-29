From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pluralizer: fix version in pyproject.toml
Date: Wed, 29 Jul 2026 11:56:25 +0000
Message-ID: <547065.c5117390745@nixpkgs.nixlore.dev>
In-Reply-To: <547065@nixpkgs.nixlore.dev>
References: <547065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547065#issuecomment-5117390745
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547065`
Commit: [`01c6a50c4b5ec31c178f54a10c28813c6f8964a7`](https://github.com/NixOS/nixpkgs/commit/01c6a50c4b5ec31c178f54a10c28813c6f8964a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01c6a50c4b5ec31c178f54a10c28813c6f8964a7..pull/547065/head))
Merge: [`e189bc5e1b180e825810ecd3ffbfa16aa0e31a3e`](https://github.com/NixOS/nixpkgs/commit/e189bc5e1b180e825810ecd3ffbfa16aa0e31a3e)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30449214775/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/0jb8xxvd7d0mhvvnnckvf84ym3sspawl-python3.14-pluralizer-2.0.0 \
  /nix/store/f74f4rlaa7z9by6qd92nv08hrcjwvm88-python3.13-pluralizer-2.0.0-dist \
  /nix/store/ccixczwak1h083qly1hi06iwc24vqsm8-python3.13-pluralizer-2.0.0 \
  /nix/store/aipan9w299b3q2ha9nn2i8p2v1m241c2-python3.14-pluralizer-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/6n4r8kgih53j89yrmn856zcdi6rncxp5-python3.14-pluralizer-2.0.0-dist \
  /nix/store/fm7d6r8hyl4yxdbdp4wxrmh8v2m2nk04-python3.13-pluralizer-2.0.0-dist \
  /nix/store/6mxlljhc7cnkmcb9a8886y8x712px4kl-python3.13-pluralizer-2.0.0 \
  /nix/store/kx3xv9l9xr1awswrlj8nsqd1scx21yb0-python3.14-pluralizer-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/b42v0qmyvx20lnizaddsbk2n7d3hnz3y-python3.13-pluralizer-2.0.0 \
  /nix/store/875y4lxvy4dl528ijn6qxss8ffxrh19i-python3.14-pluralizer-2.0.0-dist \
  /nix/store/mffj201r59zq0swvdlwwv9pq2j6jj5zf-python3.14-pluralizer-2.0.0 \
  /nix/store/ygbap4mlcmmjl55wvcl2yr1wcja6fqjm-python3.13-pluralizer-2.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pluralizer
- python314Packages.pluralizer

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.pluralizer
- python314Packages.pluralizer

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.pluralizer
- python314Packages.pluralizer
