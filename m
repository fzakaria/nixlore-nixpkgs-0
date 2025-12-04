From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaidan: fix compatibility with qt 6.10
Date: Thu, 04 Dec 2025 10:23:33 +0000
Message-ID: <467792.c3611354758@nixpkgs.nixlore.dev>
In-Reply-To: <467792@nixpkgs.nixlore.dev>
References: <467792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467792#issuecomment-3611354758
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467792`
Commit: [`66442e912dbc9d21505e3a94228e22a174371f76`](https://github.com/NixOS/nixpkgs/commit/66442e912dbc9d21505e3a94228e22a174371f76) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/66442e912dbc9d21505e3a94228e22a174371f76..pull/467792/head))
Merge: [`bd0ca2f74a62aa3593502e5d5a5c2dbf2f7a897f`](https://github.com/NixOS/nixpkgs/commit/bd0ca2f74a62aa3593502e5d5a5c2dbf2f7a897f)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19925358610

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467792-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/5gw9wpghvdprzv1vpwdyya9zrxvshfbl-kaidan-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467792-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/14xdsdc9j1si3bxnz501msfdyr44jm8m-kaidan-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kaidan

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kaidan

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
