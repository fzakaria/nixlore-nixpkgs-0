From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: modernize, bump
Date: Sat, 18 Oct 2025 22:08:34 +0000
Message-ID: <453117.c3418870701@nixpkgs.nixlore.dev>
In-Reply-To: <453117@nixpkgs.nixlore.dev>
References: <453117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453117#issuecomment-3418870701
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453117`
Commit: [`1d1368c7f54d1d3e85e2c44fff1c3f4b9929172c`](https://github.com/NixOS/nixpkgs/commit/1d1368c7f54d1d3e85e2c44fff1c3f4b9929172c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d1368c7f54d1d3e85e2c44fff1c3f4b9929172c..pull/453117/head))
Merge: [`a8ca7d4374fe784925c5ffb1bf92ce6d2758b823`](https://github.com/NixOS/nixpkgs/commit/a8ca7d4374fe784925c5ffb1bf92ce6d2758b823)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/18621474160

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453117-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/grzv3zfy9jz7nx4dlbq6r0s670lz9xbx-swiftformat-0.58.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453117-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g6ag79y6lrc8298xvg7cs4k6jwf1yn0p-swiftformat-0.58.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453117-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/q7g0g4l0niijil4zvf3216hn9zdkggsh-swiftformat-0.58.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453117-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/k4a99hxcmc1gy757hvqmrljpxl87lgnw-swiftformat-0.58.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- swiftformat

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- swiftformat
