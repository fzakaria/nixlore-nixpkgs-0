From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bspwm: fix hash, set strictDeps, structuredAttrs
Date: Sat, 16 May 2026 09:23:43 +0000
Message-ID: <520758.c4466449023@nixpkgs.nixlore.dev>
In-Reply-To: <520758@nixpkgs.nixlore.dev>
References: <520758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520758#issuecomment-4466449023
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520758`
Commit: [`880753cad36bf35c67a176d32c214aed68af20ef`](https://github.com/NixOS/nixpkgs/commit/880753cad36bf35c67a176d32c214aed68af20ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/880753cad36bf35c67a176d32c214aed68af20ef..pull/520758/head))
Merge: [`0ef5d30a4668b9bf0dfba7604c634fc458160f03`](https://github.com/NixOS/nixpkgs/commit/0ef5d30a4668b9bf0dfba7604c634fc458160f03)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957445378

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520758-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/nshsb3cliwnb86ak0dycg61bjaz2h68d-bsp-layout-unstable-2022-06-19 \
  /nix/store/j7l7dlr4m4jgni06x1b1vgiyr40gskbd-bspwm-0.9.12
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520758-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/mykl72vxdn7wr7zh9yfzvb7srhz4i3wd-bsp-layout-unstable-2022-06-19 \
  /nix/store/b43fgba1cqjr3b3qacqny4k3inszs5dn-bspwm-0.9.12
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bsp-layout
- bspwm

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bsp-layout
- bspwm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
