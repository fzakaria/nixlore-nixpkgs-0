From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-track: set __structuredAttrs, fix versionCheckHook
Date: Sat, 16 May 2026 09:20:21 +0000
Message-ID: <520754.c4466442249@nixpkgs.nixlore.dev>
In-Reply-To: <520754@nixpkgs.nixlore.dev>
References: <520754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520754#issuecomment-4466442249
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520754`
Commit: [`c5aeb7cc642d688ca04c2a07ce1783e66fb11df7`](https://github.com/NixOS/nixpkgs/commit/c5aeb7cc642d688ca04c2a07ce1783e66fb11df7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5aeb7cc642d688ca04c2a07ce1783e66fb11df7..pull/520754/head))
Merge: [`4fd54fa3184d3b07c81c1f6dd36cd741005cfa8d`](https://github.com/NixOS/nixpkgs/commit/4fd54fa3184d3b07c81c1f6dd36cd741005cfa8d)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957443611

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520754-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/29a5zq2bjfar08jk1p3plhbmlm53yy77-nixpkgs-track-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520754-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/5mryhid5bjbd0yz2ivbx4sdp5xwbwrmz-nixpkgs-track-0.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520754-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/bblgd74xx5w1hczdsg2hkbkab0ggm7v8-nixpkgs-track-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520754-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/85fw0kvcc7kqyiaszlicmhg6jyri734b-nixpkgs-track-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-track

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nixpkgs-track

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-track

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nixpkgs-track
