From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Sat, 06 Jun 2026 19:16:54 +0000
Message-ID: <527053.c4640095104@nixpkgs.nixlore.dev>
In-Reply-To: <527053@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#issuecomment-4640095104
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527053`
Commit: [`a0adb4c516c6c5e9908c35bcbe4c33708fd6b819`](https://github.com/NixOS/nixpkgs/commit/a0adb4c516c6c5e9908c35bcbe4c33708fd6b819) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a0adb4c516c6c5e9908c35bcbe4c33708fd6b819..pull/527053/head))
Merge: [`eee1c902eccce912825c3cfcdba9ee81c29008ea`](https://github.com/NixOS/nixpkgs/commit/eee1c902eccce912825c3cfcdba9ee81c29008ea)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/27071321016

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2b6z29f6qf0n6agbwxy07ajh4q6dd3ph-antigravity-cli-1.0.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rdzwdhmmvpd98ri50xbpkl10hnlvf2aa-antigravity-cli-1.0.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/y8gfs9bkdbqlq8mhwgnp8zmin8h1xh19-antigravity-cli-1.0.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-527053-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/0fz8vsj9ywa6cn4pc3b37bj4jag32sx9-antigravity-cli-1.0.6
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
