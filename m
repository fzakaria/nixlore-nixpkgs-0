From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saga: 9.11.1 -> 9.11.3
Date: Wed, 25 Feb 2026 10:32:40 +0000
Message-ID: <493872.c3958303629@nixpkgs.nixlore.dev>
In-Reply-To: <493872@nixpkgs.nixlore.dev>
References: <493872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493872#issuecomment-3958303629
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493872`
Commit: [`8dff3f05dd5495b59106768fe9c2be5044c5b077`](https://github.com/NixOS/nixpkgs/commit/8dff3f05dd5495b59106768fe9c2be5044c5b077) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dff3f05dd5495b59106768fe9c2be5044c5b077..pull/493872/head))
Merge: [`9e2877564c41ce3a3735bcf42950d6810a4b0e68`](https://github.com/NixOS/nixpkgs/commit/9e2877564c41ce3a3735bcf42950d6810a4b0e68)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/22390668637

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493872-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/jxjxi6a6pqlkbcdb865gkv0dl3w8x4gr-saga-9.11.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493872-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/p5k8sy63k7xj9n3q4rjvw3wcb6n6s9wy-saga-9.11.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493872-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/lpkblhsjm569j85wh400fqbf7l5kxkyg-saga-9.11.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- saga

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- saga

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- saga

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- saga
