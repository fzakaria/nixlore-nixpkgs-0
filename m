From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasm: modernize
Date: Fri, 12 Jun 2026 07:06:20 +0000
Message-ID: <529402.c4688339080@nixpkgs.nixlore.dev>
In-Reply-To: <529402@nixpkgs.nixlore.dev>
References: <529402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529402#issuecomment-4688339080
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529402`
Commit: [`411c555a352e20e111cb5a2b4d277ac527339dd6`](https://github.com/NixOS/nixpkgs/commit/411c555a352e20e111cb5a2b4d277ac527339dd6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/411c555a352e20e111cb5a2b4d277ac527339dd6..pull/529402/head))
Merge: [`8c339d669cf29df59c1e0a81f586d0241fcbaa67`](https://github.com/NixOS/nixpkgs/commit/8c339d669cf29df59c1e0a81f586d0241fcbaa67)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27400075291

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529402-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/g8p9g5sra44slc13in2bmc03ggc4xzhj-rasm-3.2.4bis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-529402-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/clq4qzyk5nclnp2g5wcq2n5a5ygmhy0s-rasm-3.2.4bis
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529402-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/npspgrbl4sg5whpan6psjbjyyj7lcbr8-rasm-3.2.4bis
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-529402-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l7j513ndvj22220rpb1gj29ip1m0ckrj-rasm-3.2.4bis
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rasm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rasm

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rasm

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rasm
