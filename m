From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kache: fix build with system libraries
Date: Mon, 09 Nov 2026 06:30:36 +0000
Message-ID: <585273.c6733817155@nixpkgs.nixlore.dev>
In-Reply-To: <585273@nixpkgs.nixlore.dev>
References: <585273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585273#issuecomment-6733817155
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585273 --tests`
Commit: [`1005ecbe405014457d0a9c1f13f89a1edef13a77`](https://github.com/NixOS/nixpkgs/commit/1005ecbe405014457d0a9c1f13f89a1edef13a77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1005ecbe405014457d0a9c1f13f89a1edef13a77..pull/585273/head))
Merge: [`f6a52e104f0fe691bb83e164140f18ac7e873cfe`](https://github.com/NixOS/nixpkgs/commit/f6a52e104f0fe691bb83e164140f18ac7e873cfe)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/42570628280/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/34ii6a500ni8bbl2gwd66zwasbhvacxg-kache-2.0.1-shims \
  /nix/store/kgp7kyx9wqsj08w8gxg280p6hynqx2rx-kache-2.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/56swd9dwjv8l6p34xnrbr04365qqapa6-kache-2.0.1-shims \
  /nix/store/8hygjk7widy3zbpxkdsbmly0gpjb3579-kache-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/rfdavyi29nn3vmvd976z3xiqblh167m1-kache-2.0.1-shims \
  /nix/store/6hyf7kg30liiihq0qf8d2id7vj2m9plx-kache-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kache

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kache

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kache
