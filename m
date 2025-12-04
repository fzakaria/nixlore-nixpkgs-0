From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dockerfile: 8.3.3 -> 8.3.4
Date: Thu, 04 Dec 2025 02:16:57 +0000
Message-ID: <467691.c3609693783@nixpkgs.nixlore.dev>
In-Reply-To: <467691@nixpkgs.nixlore.dev>
References: <467691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467691#issuecomment-3609693783
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467691`
Commit: [`7096eb784771453d7ae958633885cc85577d1af0`](https://github.com/NixOS/nixpkgs/commit/7096eb784771453d7ae958633885cc85577d1af0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7096eb784771453d7ae958633885cc85577d1af0..pull/467691/head))
Merge: [`c2c5b9cbcfacec9ba8d50e06f2e08821acec2554`](https://github.com/NixOS/nixpkgs/commit/c2c5b9cbcfacec9ba8d50e06f2e08821acec2554)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/19915233581

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467691-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rlrcjgf7yr71rfri8di2vd23936gbghk-ocaml5.3.0-dockerfile-8.3.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467691-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/skhzhxxbjq7r8q2zn6jdjir8k0nvyda8-ocaml5.3.0-dockerfile-8.3.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467691-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/n703jlpi7amlla3g1gp5chmsfpq4aliv-ocaml5.3.0-dockerfile-8.3.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467691-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ln8mmg2fiyyigl9ricmf3hqlcg4bxb4w-ocaml5.3.0-dockerfile-8.3.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile
