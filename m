From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zvm: 0.8.10 -> 0.8.11
Date: Thu, 01 Jan 2026 00:22:10 +0000
Message-ID: <475741.c3703094048@nixpkgs.nixlore.dev>
In-Reply-To: <475741@nixpkgs.nixlore.dev>
References: <475741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475741#issuecomment-3703094048
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475741`
Commit: [`93d0f90099f5f3b9295aae90ccbce4e2d14e1160`](https://github.com/NixOS/nixpkgs/commit/93d0f90099f5f3b9295aae90ccbce4e2d14e1160) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/93d0f90099f5f3b9295aae90ccbce4e2d14e1160..pull/475741/head))
Merge: [`6eda16e2ac1e67cab885fa7b31be437e7d03ae8d`](https://github.com/NixOS/nixpkgs/commit/6eda16e2ac1e67cab885fa7b31be437e7d03ae8d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/20629457063

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475741-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qnwm1krfdimaihfz4rwb7i56vw0cj5bs-zvm-0.8.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475741-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/3xln7m8z95v5k9m1132r92dd4mlxmpsq-zvm-0.8.11
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475741-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mjrbh2w4gy2rjb01ls8sfj1jyrm19bn1-zvm-0.8.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475741-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jjf68ibs4cfbyhxcbzw59ql4k5pd0rhr-zvm-0.8.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zvm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zvm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zvm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zvm
