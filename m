From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-25.11] nextcloud-talk-desktop: 2.0.3 -> 2.0.4, add darwin support, fix missing library
Date: Sat, 06 Dec 2025 19:13:57 +0000
Message-ID: <468499.c3620983737@nixpkgs.nixlore.dev>
In-Reply-To: <468499@nixpkgs.nixlore.dev>
References: <468499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468499#issuecomment-3620983737
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468499`
Commit: [`b9a0a6124bfaae450d2c1b0b14764a4ef646af47`](https://github.com/NixOS/nixpkgs/commit/b9a0a6124bfaae450d2c1b0b14764a4ef646af47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9a0a6124bfaae450d2c1b0b14764a4ef646af47..pull/468499/head))
Merge: [`1c64b6cd3fc8f8315e6cf84c45220b799ec7b89f`](https://github.com/NixOS/nixpkgs/commit/1c64b6cd3fc8f8315e6cf84c45220b799ec7b89f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19992986754

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468499-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/brrmxc84icg1qdpilcpa4sn58b60q8i7-nextcloud-talk-desktop-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nextcloud-talk-desktop

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nextcloud-talk-desktop

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- nextcloud-talk-desktop
