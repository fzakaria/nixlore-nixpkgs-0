From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares-cli: pin to nodejs_22
Date: Sun, 04 Jan 2026 18:39:20 +0000
Message-ID: <476898.c3708322250@nixpkgs.nixlore.dev>
In-Reply-To: <476898@nixpkgs.nixlore.dev>
References: <476898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476898#issuecomment-3708322250
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476898`
Commit: [`d063f15c5383f732bb332113010f9f05676db1b1`](https://github.com/NixOS/nixpkgs/commit/d063f15c5383f732bb332113010f9f05676db1b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d063f15c5383f732bb332113010f9f05676db1b1..pull/476898/head))
Merge: [`07ae0d87557155d8516def61cd3d70f25eb2f9f1`](https://github.com/NixOS/nixpkgs/commit/07ae0d87557155d8516def61cd3d70f25eb2f9f1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20697277799

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476898-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9f34vw8l8l8vkjnr3xkpimprdsn9npa7-ares-cli-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476898-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1n5jw0f6c9g7x429xwld9kjzx5ds0zvi-ares-cli-3.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476898-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zgrp5bhi8d1dxxk27dbby9j104359mz6-ares-cli-3.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476898-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zgbpg6yvwhj848fsvfs108264nwx4mb4-ares-cli-3.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ares-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ares-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ares-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ares-cli
