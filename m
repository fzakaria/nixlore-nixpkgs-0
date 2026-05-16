From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.4.0 -> 17.5.0
Date: Sat, 16 May 2026 03:30:00 +0000
Message-ID: <520673.c4465402923@nixpkgs.nixlore.dev>
In-Reply-To: <520673@nixpkgs.nixlore.dev>
References: <520673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520673#issuecomment-4465402923
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520673`
Commit: [`53508a25f191af284d8798df188636305a21eda4`](https://github.com/NixOS/nixpkgs/commit/53508a25f191af284d8798df188636305a21eda4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53508a25f191af284d8798df188636305a21eda4..pull/520673/head))
Merge: [`00ee642fa2f4757f1f578702498966f152eb377a`](https://github.com/NixOS/nixpkgs/commit/00ee642fa2f4757f1f578702498966f152eb377a)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/25951399266

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520673-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/glgl4y0wsim4gmf910dil041yzawk8bl-topgrade-17.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520673-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/jmbshvr7s953mhq8r0ac2sm5ww572d4w-topgrade-17.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520673-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/8ha066lhlnyi049whkwf1cjj0lgmak1g-topgrade-17.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520673-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/x42q6g0pw09ylrgmwprac2gazx445rjq-topgrade-17.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- topgrade
