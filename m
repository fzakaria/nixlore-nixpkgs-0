From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: Skip failing test on Darwin
Date: Mon, 12 Jan 2026 12:43:22 +0000
Message-ID: <479323.c3738376459@nixpkgs.nixlore.dev>
In-Reply-To: <479323@nixpkgs.nixlore.dev>
References: <479323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479323#issuecomment-3738376459
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479323`
Commit: [`3211a7fce579e9a940bf4ee5f98f2c4fbc1b0233`](https://github.com/NixOS/nixpkgs/commit/3211a7fce579e9a940bf4ee5f98f2c4fbc1b0233) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3211a7fce579e9a940bf4ee5f98f2c4fbc1b0233..pull/479323/head))
Merge: [`aa63cad5ea4f91667a611acc78b2c52fa14ceae1`](https://github.com/NixOS/nixpkgs/commit/aa63cad5ea4f91667a611acc78b2c52fa14ceae1)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20919226053

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479323-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/bpxbi8kvalnl9fdvk3d66j3jam3bsvcx-jjui-0.9.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-479323-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/idshid0nwgxmjrp3zbcpsyykjcln38r1-jjui-0.9.9
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479323-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rmqjxn4g1l3499aj8lv0b0ay7cpsn25r-jjui-0.9.9
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-479323-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/2wc5ikiwplf7xsvq8l46fvqisbvr76iq-jjui-0.9.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jjui

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- jjui
