From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.stac-validator: fix pyproject name
Date: Thu, 30 Jul 2026 09:26:32 +0000
Message-ID: <547349.c5129020312@nixpkgs.nixlore.dev>
In-Reply-To: <547349@nixpkgs.nixlore.dev>
References: <547349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547349#issuecomment-5129020312
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547349`
Commit: [`63d365c462a00f3a4b0da2fe31ac61ad2720dadf`](https://github.com/NixOS/nixpkgs/commit/63d365c462a00f3a4b0da2fe31ac61ad2720dadf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63d365c462a00f3a4b0da2fe31ac61ad2720dadf..pull/547349/head))
Merge: [`4354a1a353be52e44580a9a6492e7d4e32bded4f`](https://github.com/NixOS/nixpkgs/commit/4354a1a353be52e44580a9a6492e7d4e32bded4f)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30530434115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/7g0jr8302b64micr2jy0p945xa32nxn5-python3.13-stac-validator-4.4.0 \
  /nix/store/0kibrr02bcdsp51xlx5hfaxwsy2d3wah-python3.13-stac-validator-4.4.0-dist \
  /nix/store/zbwra4vrr753c4ik32alls5zj49b60c0-python3.14-stac-validator-4.4.0-dist \
  /nix/store/kw32wd1y44591pfbjl640ix1p51zzxla-python3.14-stac-validator-4.4.0 \
  /nix/store/qd4i27lmjm9mwj7h0rd2ixvp6rmy7jvb-python3.14-stac-validator-4.4.0-dist \
  /nix/store/mwr0xcfra72s7rb4hyfkj0s0sm83ma36-python3.14-stac-validator-4.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/gfd38hnr5cwqw1sda0ms7laxzd3ficzh-python3.14-stac-validator-4.4.0-dist \
  /nix/store/7i4y56pz427z64y1rmjlkm77wzyrhjaw-python3.14-stac-validator-4.4.0-dist \
  /nix/store/l0262jj3nrw46cfas6y4z1f34704n6gc-python3.13-stac-validator-4.4.0 \
  /nix/store/4qpz59vr1c3nqbxzpfa666h313i6b7d4-python3.14-stac-validator-4.4.0 \
  /nix/store/w625ldbha1w9z9r9dka6ym2vw10dgkw4-python3.14-stac-validator-4.4.0 \
  /nix/store/9ps8a2gxp4jhhzv74s5d58q3z7y4a21c-python3.13-stac-validator-4.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/m4qphjcl2cs0wxrhvayss3hq78q2rdyj-python3.14-stac-validator-4.4.0 \
  /nix/store/imxc6j3lyfs5dqamizyc76404cf2bniv-python3.14-stac-validator-4.4.0-dist \
  /nix/store/f66l3swzxqp86ib11v6spshbs2k9ri6y-python3.13-stac-validator-4.4.0 \
  /nix/store/1jjanqvfj9zhgdx513qwhm864ifk047z-python3.14-stac-validator-4.4.0-dist \
  /nix/store/91j3hgq90adk2csw2r91cgx5fqib2mdf-python3.14-stac-validator-4.4.0 \
  /nix/store/6xm2b76csmxmpx7lcs655gsg6falvn0i-python3.13-stac-validator-4.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.stac-validator
- python314Packages.stac-validator
- stac-validator

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.stac-validator
- python314Packages.stac-validator
- stac-validator

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- python313Packages.stac-validator
- python314Packages.stac-validator
- stac-validator
