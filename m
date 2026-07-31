From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stac-validator: 4.4.0 -> 4.6.1
Date: Fri, 31 Jul 2026 08:26:24 +0000
Message-ID: <547407.c5140890367@nixpkgs.nixlore.dev>
In-Reply-To: <547407@nixpkgs.nixlore.dev>
References: <547407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547407#issuecomment-5140890367
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 547407`
Commit: [`c3ce3bf3f8d6084c11f39e04327bcb0777eb2899`](https://github.com/NixOS/nixpkgs/commit/c3ce3bf3f8d6084c11f39e04327bcb0777eb2899) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c3ce3bf3f8d6084c11f39e04327bcb0777eb2899..pull/547407/head))
Merge: [`8f1e87dec981f6afed65a7d47c092c9d2f6a0e61`](https://github.com/NixOS/nixpkgs/commit/8f1e87dec981f6afed65a7d47c092c9d2f6a0e61)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30616027806/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/w0c5iwnzrwp38bj8k38mawrrjd18byp2-python3.14-stac-validator-4.5.0-dist \
  /nix/store/lz6mzq5n68bcnq8830003wsl8iwsda7v-python3.14-stac-validator-4.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/akri6yzszq3c8v7d9a237qymrlhnc0a4-python3.14-stac-validator-4.5.0-dist \
  /nix/store/iv6dq6c4wnhwgrg9s89757dp7gq51j33-python3.14-stac-validator-4.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qqqvnb6a0prgpgi0qpfcnb72k9qv654s-python3.14-stac-validator-4.5.0-dist \
  /nix/store/9anxbrsasmx1bxm76q8lfabfvnkb4skc-python3.14-stac-validator-4.5.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.stac-validator
- python314Packages.stac-validator

  :white_check_mark: 1 package built:

- stac-validator

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.stac-validator
- python314Packages.stac-validator

  :white_check_mark: 1 package built:

- stac-validator

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.stac-validator
- python314Packages.stac-validator

  :white_check_mark: 1 package built:

- stac-validator
