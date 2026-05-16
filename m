From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dix: modernize
Date: Sat, 16 May 2026 08:46:22 +0000
Message-ID: <520744.c4466373302@nixpkgs.nixlore.dev>
In-Reply-To: <520744@nixpkgs.nixlore.dev>
References: <520744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520744#issuecomment-4466373302
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520744`
Commit: [`b9376edbcd63da2ddf2544cb317595f41f25cfcb`](https://github.com/NixOS/nixpkgs/commit/b9376edbcd63da2ddf2544cb317595f41f25cfcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9376edbcd63da2ddf2544cb317595f41f25cfcb..pull/520744/head))
Merge: [`44aa4c2e9365a7eb15d0a75373d1ff7985b27039`](https://github.com/NixOS/nixpkgs/commit/44aa4c2e9365a7eb15d0a75373d1ff7985b27039)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957437533

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520744-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ibh6jwyjizzzfg1g5m4qcmy3vifknh07-dix-1.4.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520744-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/a8agy965b980c14d12ssms90796qr6px-dix-1.4.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520744-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/kyb7pg73hz93i2f8h9nx6znfkh43j6qq-dix-1.4.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520744-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ca0j0l6ilvcrjah2m6x8wnipwp4vvbb1-dix-1.4.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dix
