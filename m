From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Mon, 08 Jun 2026 03:38:30 +0000
Message-ID: <527053.c4645210360@nixpkgs.nixlore.dev>
In-Reply-To: <527053@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#issuecomment-4645210360
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527053`
Commit: [`f09d7b7c24cc91f09dc578dc5c35af94c3bd0ebd`](https://github.com/NixOS/nixpkgs/commit/f09d7b7c24cc91f09dc578dc5c35af94c3bd0ebd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f09d7b7c24cc91f09dc578dc5c35af94c3bd0ebd..pull/527053/head))
Merge: [`956996616dfdb757df1f39839b01a7fe6d3aa107`](https://github.com/NixOS/nixpkgs/commit/956996616dfdb757df1f39839b01a7fe6d3aa107)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27114438037

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4h9yh245vc0jcly3wa2f6z3i845z21gj-antigravity-cli-1.0.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2fzkqivxph3z6iysbdfk3ni1izvpy2br-antigravity-cli-1.0.7
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c5rsr0a4yv0f3mh28423rl9s0apq3z51-antigravity-cli-1.0.7
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fibdfpggq2cfn6im1mls6a5rlmrx4a6s-antigravity-cli-1.0.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- antigravity-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- antigravity-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- antigravity-cli
