From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-import-export: 4.3.14 -> 4.4.0
Date: Sun, 18 Jan 2026 19:11:59 +0000
Message-ID: <480933.c3765625251@nixpkgs.nixlore.dev>
In-Reply-To: <480933@nixpkgs.nixlore.dev>
References: <480933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480933#issuecomment-3765625251
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480933`
Commit: [`8a908580265cf9611b9aa782c2cb4dd0b9dcf2a6`](https://github.com/NixOS/nixpkgs/commit/8a908580265cf9611b9aa782c2cb4dd0b9dcf2a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8a908580265cf9611b9aa782c2cb4dd0b9dcf2a6..pull/480933/head))
Merge: [`c44664f745a6fac89a9fce0cd2d0f9aa460289bf`](https://github.com/NixOS/nixpkgs/commit/c44664f745a6fac89a9fce0cd2d0f9aa460289bf)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21116947461

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480933-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a0pckn6x1g4k1mwk0b7vv72fbi3gphf6-glitchtip-5.1.1 \
  /nix/store/hzjkhb1ikvs0yn4aii0xy1mxf821zha2-python3.13-django-import-export-4.4.0 \
  /nix/store/4g205w6pbf40a0kxbc3hmpafmkd654vm-python3.13-django-import-export-4.4.0-dist \
  /nix/store/75v2jfambqhhnh3nmf51w20q6faziwbq-python3.14-django-import-export-4.4.0 \
  /nix/store/syj74b2ds6xh1g2kr3y0wp1dzff10p0x-python3.14-django-import-export-4.4.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480933-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q4v00jc781rx6saphhdbd95mwn38fk2c-glitchtip-5.1.1 \
  /nix/store/0ch7kh0irby4q39yipa23kn2zrcsdf54-python3.13-django-import-export-4.4.0 \
  /nix/store/canpy5va3jj288d09ac1rl35j1nksg58-python3.13-django-import-export-4.4.0-dist \
  /nix/store/xi2fn1a94nfybdfjng3fpy16sr97wnbc-python3.14-django-import-export-4.4.0 \
  /nix/store/zirdhq8r0anzlqm6jjsh52n0j6xlbhl7-python3.14-django-import-export-4.4.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480933-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pgcsrwsnag4xs7qkg9if9b4wvcsrzlrf-glitchtip-5.1.1 \
  /nix/store/fps5qgifsvrgfi300mhnz0ascx2q8dv5-python3.13-django-import-export-4.4.0 \
  /nix/store/vrrdri93s2d5hvpxiqvmv5znym0arcbx-python3.13-django-import-export-4.4.0-dist \
  /nix/store/vnssr4fp6nb5q7kzf38iiivifxpaih53-python3.14-django-import-export-4.4.0 \
  /nix/store/0ad2n6whx2b36bkz4wsvblcmda2n783i-python3.14-django-import-export-4.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480933-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jz3j5ghrmzflyqrn6wfwmgzrg7r64map-glitchtip-5.1.1 \
  /nix/store/nvr0l6yw52mqcjnkjrqq8pq4l59rsj54-python3.13-django-import-export-4.4.0 \
  /nix/store/36mv7k307jls424y0hjzvxmclx7asz7m-python3.13-django-import-export-4.4.0-dist \
  /nix/store/lp4lzdcc490dk9hvdi1wpyw028w38anh-python3.14-django-import-export-4.4.0 \
  /nix/store/mj7bp5j1ni5j0hnkv03z9w991n4sndvk-python3.14-django-import-export-4.4.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- glitchtip
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- glitchtip
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- glitchtip
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- glitchtip
- python313Packages.django-import-export
- python313Packages.django-import-export.dist
- python314Packages.django-import-export
- python314Packages.django-import-export.dist
