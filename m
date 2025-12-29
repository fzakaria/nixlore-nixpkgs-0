From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax-utils: 1.3.8 -> 1.3.10
Date: Mon, 29 Dec 2025 23:42:38 +0000
Message-ID: <464821.c3697814168@nixpkgs.nixlore.dev>
In-Reply-To: <464821@nixpkgs.nixlore.dev>
References: <464821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464821#issuecomment-3697814168
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464821`
Commit: [`6a33ab8b96f052670051ffe87ffa1257bbaf58d4`](https://github.com/NixOS/nixpkgs/commit/6a33ab8b96f052670051ffe87ffa1257bbaf58d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a33ab8b96f052670051ffe87ffa1257bbaf58d4..pull/464821/head))
Merge: [`7d0fe677992c4f7f8f13f8132dc49f025d4f0bdb`](https://github.com/NixOS/nixpkgs/commit/7d0fe677992c4f7f8f13f8132dc49f025d4f0bdb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20585092848

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464821-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3ld7szqcpc9p5w0p9mzp6s49i7adad0p-pax-utils-1.3.10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464821-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vffjz5v0s2q9a1f5xhn5zm2qs29yfs2w-pax-utils-1.3.10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464821-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cp028icxvhyh2kfas4lh3wvwczn8j0pc-pax-utils-1.3.10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464821-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a0awg6hq81836570anr1v1xbb2qsq4l1-pax-utils-1.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pax-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pax-utils

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pax-utils

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pax-utils
