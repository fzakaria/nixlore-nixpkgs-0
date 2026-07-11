From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: 17.6.2 -> 17.7.0
Date: Sat, 11 Jul 2026 08:21:20 +0000
Message-ID: <540489.c4943842253@nixpkgs.nixlore.dev>
In-Reply-To: <540489@nixpkgs.nixlore.dev>
References: <540489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540489#issuecomment-4943842253
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540489`
Commit: [`c191186f6824f631a72812342a2635403aeea3bc`](https://github.com/NixOS/nixpkgs/commit/c191186f6824f631a72812342a2635403aeea3bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c191186f6824f631a72812342a2635403aeea3bc..pull/540489/head))
Merge: [`c78050d52249b68f47ab362d63d7de49ae78c2ed`](https://github.com/NixOS/nixpkgs/commit/c78050d52249b68f47ab362d63d7de49ae78c2ed)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/29145776261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/yvhsbrchxvyxazab3k5fgmblwqlv85fn-topgrade-17.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/a37607lgb7fwv7rljd7bacv4wqpzzkip-topgrade-17.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- topgrade

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- topgrade
