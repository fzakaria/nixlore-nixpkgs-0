From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Tue, 02 Jun 2026 09:08:04 +0000
Message-ID: <527053.c4600801193@nixpkgs.nixlore.dev>
In-Reply-To: <527053@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#issuecomment-4600801193
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527053`
Commit: [`268a4a4d7ece1ef2a998b03df12f1e05dec97b59`](https://github.com/NixOS/nixpkgs/commit/268a4a4d7ece1ef2a998b03df12f1e05dec97b59) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/268a4a4d7ece1ef2a998b03df12f1e05dec97b59..pull/527053/head))
Merge: [`5bb02795dd0d8596dc9231956f3e5edf43cc68ce`](https://github.com/NixOS/nixpkgs/commit/5bb02795dd0d8596dc9231956f3e5edf43cc68ce)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/26809696937

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xc3z65falawi85x62cnbn29w6dxssmqn-antigravity-cli-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/l3xzrz29yf20qxnb3j0xlc7ymbf4qfpc-antigravity-cli-1.0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/j0a9983xs8m8fwry81gk9gm6kmg9sv9f-antigravity-cli-1.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/il85znz697wvisxynr428b6kyfwipmjf-antigravity-cli-1.0.4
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
