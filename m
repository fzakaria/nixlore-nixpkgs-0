From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.modal: 1.4.2 -> 1.5.2, modernize
Date: Fri, 17 Jul 2026 02:21:39 +0000
Message-ID: <542786.c4998365879@nixpkgs.nixlore.dev>
In-Reply-To: <542786@nixpkgs.nixlore.dev>
References: <542786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542786#issuecomment-4998365879
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542786`
Commit: [`31d109128a24e1ae0022716f936e24ec267721ba`](https://github.com/NixOS/nixpkgs/commit/31d109128a24e1ae0022716f936e24ec267721ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31d109128a24e1ae0022716f936e24ec267721ba..pull/542786/head))
Merge: [`258d0a18b082bf3255b4308c181cb8ac170c6663`](https://github.com/NixOS/nixpkgs/commit/258d0a18b082bf3255b4308c181cb8ac170c6663)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/29549323927/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/f20v69f1mlybabnqa88adwd2f82n609q-python3.13-modal-1.5.2 \
  /nix/store/nmk7329n0m5k4dz9dp01g5ci9b0q5h5d-python3.14-modal-1.5.2 \
  /nix/store/30d7yc191pjff01ll0xxr98119ws9df9-python3.13-modal-1.5.2-dist \
  /nix/store/ld1m6zhzks2696k93ahj6f2m93dv4fkf-python3.14-modal-1.5.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/69pfcma3mvd9fibdfh88300vrjdqkyps-python3.13-modal-1.5.2 \
  /nix/store/kljbm6d52iqnai8i2gs35wz120jyvwdw-python3.14-modal-1.5.2 \
  /nix/store/hk75a9z45is483a6avlw5f19v2c59k29-python3.14-modal-1.5.2-dist \
  /nix/store/slyprsilbg5xipgp6a20cibh2c141656-python3.13-modal-1.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/35vlnz2ai7if6ypv66s79s5fvzpp77mp-python3.14-modal-1.5.2-dist \
  /nix/store/qjsmjygv6d729im9gbd3z27nx4zy8xg4-python3.13-modal-1.5.2 \
  /nix/store/kwzci5bg3dw272ygsk01x12mci437qsm-python3.14-modal-1.5.2 \
  /nix/store/6l94vpz4v5jgd4fpkzq8knf1k3cnwyaj-python3.13-modal-1.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modal (python314Packages.modal)
- python313Packages.modal

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- modal (python314Packages.modal)
- python313Packages.modal

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- modal (python314Packages.modal)
- python313Packages.modal
