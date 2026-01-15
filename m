From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pygmt: 0.17.0 -> 0.18.0
Date: Thu, 15 Jan 2026 08:54:40 +0000
Message-ID: <480248.c3753620172@nixpkgs.nixlore.dev>
In-Reply-To: <480248@nixpkgs.nixlore.dev>
References: <480248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480248#issuecomment-3753620172
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480248`
Commit: [`a8e981ca4ff16bfbebb1c427bfe06ba8cd462c7d`](https://github.com/NixOS/nixpkgs/commit/a8e981ca4ff16bfbebb1c427bfe06ba8cd462c7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8e981ca4ff16bfbebb1c427bfe06ba8cd462c7d..pull/480248/head))
Merge: [`0a1c1ca9e79dae2f57730e287c450f85c0eed5f6`](https://github.com/NixOS/nixpkgs/commit/0a1c1ca9e79dae2f57730e287c450f85c0eed5f6)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/21024646187

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480248-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/hbs1b0gpy8vids82gyyng7yxhxm40mj2-python3.13-pygmt-0.18.0 \
  /nix/store/9ymaj54n1p6zvn3y3bga1kxav8hs9dav-python3.13-pygmt-0.18.0-dist \
  /nix/store/glla87sbvqyqwkvdjc50k7f5apqg1851-python3.14-pygmt-0.18.0 \
  /nix/store/7va90f8xynwas59rg4lq1b7mw0kfqv56-python3.14-pygmt-0.18.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-480248-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/zc8ynk9d2d7d77wpmvnml86zskxiaq3x-python3.13-pygmt-0.18.0 \
  /nix/store/sl9lha4x09d4blapi912aawhbcpny4fi-python3.13-pygmt-0.18.0-dist \
  /nix/store/2j6zvwhkzy6v59qgg2zf5qbghm4al6ps-python3.14-pygmt-0.18.0 \
  /nix/store/cr97r0p4lp25kjapvxcyrv1194623nqd-python3.14-pygmt-0.18.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-480248-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/2pr8pdp9na3986z2scwcbpl15fygwxna-python3.13-pygmt-0.18.0 \
  /nix/store/j69m43hn2whx95agl9i3jg8yc9ifdar2-python3.13-pygmt-0.18.0-dist \
  /nix/store/kwffybp3gjavq240bajyam1gprap6fbx-python3.14-pygmt-0.18.0 \
  /nix/store/859r8w2yirqjwhg40rhkgjhgqh9z6si1-python3.14-pygmt-0.18.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pygmt
- python313Packages.pygmt.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pygmt
- python313Packages.pygmt.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pygmt
- python313Packages.pygmt.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.pygmt
- python313Packages.pygmt.dist
- python314Packages.pygmt
- python314Packages.pygmt.dist
