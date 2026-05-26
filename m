From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dockerfile: 8.3.9 -> 8.4.0
Date: Tue, 26 May 2026 21:51:03 +0000
Message-ID: <523699.c4549275736@nixpkgs.nixlore.dev>
In-Reply-To: <523699@nixpkgs.nixlore.dev>
References: <523699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523699#issuecomment-4549275736
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523699`
Commit: [`55854843924fbf0a590c44efe817c5fee6b16f44`](https://github.com/NixOS/nixpkgs/commit/55854843924fbf0a590c44efe817c5fee6b16f44) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55854843924fbf0a590c44efe817c5fee6b16f44..pull/523699/head))
Merge: [`4f55236f2d4a611f614bb6b916111419d9599ae9`](https://github.com/NixOS/nixpkgs/commit/4f55236f2d4a611f614bb6b916111419d9599ae9)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26476986757

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523699-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l4ypm8i3qbymaimbmpdxv6j8041bdaqj-ocaml5.4.1-dockerfile-8.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523699-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/hqsxjjc2sxx7hycik2i93qqzc0xnr67g-ocaml5.4.1-dockerfile-8.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523699-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/wpxmyf3nsxg9hj2ldiad0i0h2lsqrwp1-ocaml5.4.1-dockerfile-8.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523699-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/asbrvn7w8r6ygb413wijqmrpy8wcbfdx-ocaml5.4.1-dockerfile-8.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)
