From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nominatim-api: fix pname to match python metadata
Date: Mon, 27 Jul 2026 12:15:16 +0000
Message-ID: <546265.c5091158648@nixpkgs.nixlore.dev>
In-Reply-To: <546265@nixpkgs.nixlore.dev>
References: <546265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546265#issuecomment-5091158648
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 546265`
Commit: [`601a2ff5e3fdb43d4ab6ecdb3c02c272429a03ea`](https://github.com/NixOS/nixpkgs/commit/601a2ff5e3fdb43d4ab6ecdb3c02c272429a03ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/601a2ff5e3fdb43d4ab6ecdb3c02c272429a03ea..pull/546265/head))
Merge: [`2f4df97185b12bb2fec93684683e9f58d40e7f1a`](https://github.com/NixOS/nixpkgs/commit/2f4df97185b12bb2fec93684683e9f58d40e7f1a)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30262816207/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/v3wjllfk8fz2s6cda0ww473cgvphw6x2-python3.13-nominatim-api-5.3.2-dist \
  /nix/store/vy77604pqgcjf71vmk44sc5p6ihd52xs-python3.13-nominatim-api-5.3.2 \
  /nix/store/ihfihpz96gvlhnk01p7lg556kjrqq17r-python3.14-nominatim-api-5.3.2 \
  /nix/store/gpayzd3h5rq115iw62pjvxawcbqvd7r0-python3.14-nominatim-api-5.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/2ljfxg5ffbgm5xgavl99fznrpg3f5nyc-python3.13-nominatim-api-5.3.2-dist \
  /nix/store/yhk9rybfrvpmvcbsbfhgv9nq2fhpmx4j-python3.14-nominatim-api-5.3.2 \
  /nix/store/4fk7b500z9wvlzyshp1x13g5zakch9sb-python3.14-nominatim-api-5.3.2-dist \
  /nix/store/pr7fz7qqddn8dw8zx0a28cr6vndggs1l-python3.13-nominatim-api-5.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/77l7nv5sjgz3n2y81h5d8syk1pscj9vc-python3.14-nominatim-api-5.3.2-dist \
  /nix/store/as41grgbzs1s365sjyz00ypq54axsj07-python3.13-nominatim-api-5.3.2-dist \
  /nix/store/xpinkys98dinhn49dz9s1rsvg6fidnq4-python3.14-nominatim-api-5.3.2 \
  /nix/store/z6k056crr3c4n3rpwvsyh8lz6jsj1rz7-python3.13-nominatim-api-5.3.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- nominatim

  :white_check_mark: 2 packages built:

- python313Packages.nominatim-api
- python314Packages.nominatim-api

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nominatim

  :white_check_mark: 2 packages built:

- python313Packages.nominatim-api
- python314Packages.nominatim-api

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nominatim

  :white_check_mark: 2 packages built:

- python313Packages.nominatim-api
- python314Packages.nominatim-api
