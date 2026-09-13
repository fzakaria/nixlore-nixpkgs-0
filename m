From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sngrep: fix CVE-2026-90558
Date: Sun, 13 Sep 2026 18:28:50 +0000
Message-ID: <562971.c5655215318@nixpkgs.nixlore.dev>
In-Reply-To: <562971@nixpkgs.nixlore.dev>
References: <562971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562971#issuecomment-5655215318
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#562971](https://github.com/NixOS/nixpkgs/pull/562971)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 562971`
Commit: [`7fc5ad73b138a37e479d5061a4b4de06cef60688`](https://github.com/NixOS/nixpkgs/commit/7fc5ad73b138a37e479d5061a4b4de06cef60688) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7fc5ad73b138a37e479d5061a4b4de06cef60688..pull/562971/head))
Merge: [`7e9782afb7cd61e0e0cfa1356ac48f508de29bbd`](https://github.com/NixOS/nixpkgs/commit/7e9782afb7cd61e0e0cfa1356ac48f508de29bbd)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/34774456914/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/j88csdg6kj0l5wvynkcj27sfvs6mpkyc-sngrep-1.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/67lpmzv77spljapfkqbb57y7jpaiqjc2-sngrep-1.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/s6q3ramqfcch7p5iywncp104b6azh5ml-sngrep-1.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sngrep

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sngrep

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sngrep
