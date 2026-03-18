From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/goupile: init; goupile: init at 3.12.1
Date: Wed, 18 Mar 2026 09:53:31 +0000
Message-ID: <470416.c4081170568@nixpkgs.nixlore.dev>
In-Reply-To: <470416@nixpkgs.nixlore.dev>
References: <470416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470416#issuecomment-4081170568
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470416`
Commit: [`c5020dc4ebce715d56b385d50800e11e572d7774`](https://github.com/NixOS/nixpkgs/commit/c5020dc4ebce715d56b385d50800e11e572d7774) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5020dc4ebce715d56b385d50800e11e572d7774..pull/470416/head))
Merge: [`468a7084628bfbd87169cdf3b2ebd8821faf8bf2`](https://github.com/NixOS/nixpkgs/commit/468a7084628bfbd87169cdf3b2ebd8821faf8bf2)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/23238594100

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470416-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/dfivwl6xwsmkxzb2jvdh4s82g905p0l5-goupile-3.12.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470416-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lyr2pmfp086d9a1m6nx8bkwinl1kjan3-goupile-3.12.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- goupile

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- goupile

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
