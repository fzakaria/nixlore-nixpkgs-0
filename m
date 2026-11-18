From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossim: 2.12.0 -> 2.12.1-unstable-2026-07-24
Date: Wed, 18 Nov 2026 09:52:36 +0000
Message-ID: <548057.c6975021687@nixpkgs.nixlore.dev>
In-Reply-To: <548057@nixpkgs.nixlore.dev>
References: <548057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548057#issuecomment-6975021687
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 548057`
Commit: [`2c42a6a74fe82dc6455a1b10396183cf29f2b452`](https://github.com/NixOS/nixpkgs/commit/2c42a6a74fe82dc6455a1b10396183cf29f2b452) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c42a6a74fe82dc6455a1b10396183cf29f2b452..pull/548057/head))
Merge: [`59477b552940ed1d9f199e19e0671682a4195b0e`](https://github.com/NixOS/nixpkgs/commit/59477b552940ed1d9f199e19e0671682a4195b0e)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/44277529776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/y1yw7srb3r731xika38dfjwmmrhm2mka-ossim-2.12.1-unstable-2026-07-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/87hrq9aj3h3d011lpj6krvp265bqaikk-ossim-2.12.1-unstable-2026-07-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/319k9cjqp6wqhadsr3mp14ab3arsfvji-ossim-2.12.1-unstable-2026-07-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ossim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ossim

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ossim
