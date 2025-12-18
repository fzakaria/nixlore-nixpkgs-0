From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdk-ciel: init at 2.3.1
Date: Thu, 18 Dec 2025 09:38:47 +0000
Message-ID: <470163.c3669358006@nixpkgs.nixlore.dev>
In-Reply-To: <470163@nixpkgs.nixlore.dev>
References: <470163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470163#issuecomment-3669358006
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470163`
Commit: [`867433dc45aac20124dc647e704813a1135aebad`](https://github.com/NixOS/nixpkgs/commit/867433dc45aac20124dc647e704813a1135aebad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/867433dc45aac20124dc647e704813a1135aebad..pull/470163/head))
Merge: [`b26a327bb60c783b4f0c8af66c031c8e8f6e7a5f`](https://github.com/NixOS/nixpkgs/commit/b26a327bb60c783b4f0c8af66c031c8e8f6e7a5f)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/20332296839

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470163-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/2mq4bc3qqmkl1vm9kxlvj4nzrykqxz9n-ciel-2.3.1 \
  /nix/store/2s6y2hhhw6pw867d398zbz89rm5q85wa-ciel-2.3.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470163-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/fxk0x63pnra8vvl8q5lpirkkin74yavj-ciel-2.3.1 \
  /nix/store/8cy02p4qn436m9hwvj1pvwpyprd57afb-ciel-2.3.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470163-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/r4kqj7my0ll1dsn75i0rm3zgmxkbfghs-ciel-2.3.1 \
  /nix/store/gpnmdz6ahaai94q8h8w2an3sn8xkqhqj-ciel-2.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470163-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/xavj70039x35q8g0fxbkf46ypqx4l1fc-ciel-2.3.1 \
  /nix/store/jlafk63wjli9f1710l1lj3zppar9y3mh-ciel-2.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- pdk-ciel
- pdk-ciel.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- pdk-ciel
- pdk-ciel.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- pdk-ciel
- pdk-ciel.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- pdk-ciel
- pdk-ciel.dist
