From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapserver: fix mapscript library reference on Darwin
Date: Tue, 25 Nov 2025 08:27:25 +0000
Message-ID: <464834.c3574329783@nixpkgs.nixlore.dev>
In-Reply-To: <464834@nixpkgs.nixlore.dev>
References: <464834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464834#issuecomment-3574329783
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464834`
Commit: [`f1165f8e40fd9e74dac7233140dc9cfb21758084`](https://github.com/NixOS/nixpkgs/commit/f1165f8e40fd9e74dac7233140dc9cfb21758084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1165f8e40fd9e74dac7233140dc9cfb21758084..pull/464834/head))
Merge: [`3b237ace838cf7d2b836210016d79f581bca09be`](https://github.com/NixOS/nixpkgs/commit/3b237ace838cf7d2b836210016d79f581bca09be)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/19662561429

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464834-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/8xjk1z2hpwvfd7l2ld981f9jv8wr79d3-mapserver-8.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464834-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/39gdcrqlmn1kz4fbx0sa2ggygdw6kchm-mapserver-8.4.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464834-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/hzyq63lsnkq8569s5an02n7kqqn2x3ah-mapserver-8.4.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464834-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/xlrym4bmk48f3990igd3mfzimrbgr5vv-mapserver-8.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mapserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mapserver

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mapserver

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- mapserver
