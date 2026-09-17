From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbc-parser-cpp: init at 0.5.0
Date: Thu, 17 Sep 2026 04:25:13 +0000
Message-ID: <555793.c5708503370@nixpkgs.nixlore.dev>
In-Reply-To: <555793@nixpkgs.nixlore.dev>
References: <555793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555793#issuecomment-5708503370
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d5406bd`](https://github.com/Defelo/nixpkgs-review-gha/commit/d5406bd898086f9664e811afd875cd573ad6f860))

Command: `nixpkgs-review pr 555793`
Commit: [`d5cce8e7895300790dabd884dfc56896e920368e`](https://github.com/NixOS/nixpkgs/commit/d5cce8e7895300790dabd884dfc56896e920368e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5cce8e7895300790dabd884dfc56896e920368e..pull/555793/head))
Merge: [`485294b2d8f6c11a31f874ebba34dcd148f328b9`](https://github.com/NixOS/nixpkgs/commit/485294b2d8f6c11a31f874ebba34dcd148f328b9)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/35181596724/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/nqqkdb4nq54c7yd6snmgf0pkyxrk2l1i-dbc-parser-cpp-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/m33mw025vfxnlkdnk3mj07in8cwbfqh6-dbc-parser-cpp-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/4cynh4vf64bpl0wlzqi6sv4g24yvb2l7-dbc-parser-cpp-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dbc-parser-cpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dbc-parser-cpp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dbc-parser-cpp
