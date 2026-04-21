From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] psysh: unbreak, 0.12.7 -> 0.12.22
Date: Tue, 21 Apr 2026 22:09:25 +0000
Message-ID: <512207.c4292174260@nixpkgs.nixlore.dev>
In-Reply-To: <512207@nixpkgs.nixlore.dev>
References: <512207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512207#issuecomment-4292174260
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512207`
Commit: [`b63d6cc23b30deafa6fef048655d4a6d21e7ecfd`](https://github.com/NixOS/nixpkgs/commit/b63d6cc23b30deafa6fef048655d4a6d21e7ecfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b63d6cc23b30deafa6fef048655d4a6d21e7ecfd..pull/512207/head))
Merge: [`16bbb6fcf87bc16a4fb9c90fd18e298dfc98ae4c`](https://github.com/NixOS/nixpkgs/commit/16bbb6fcf87bc16a4fb9c90fd18e298dfc98ae4c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24748757670

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512207-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hbv0d89kvsrx0ycwgv8zxw4d1y79a9pj-psysh-0.12.22
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512207-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7yr50wc32p3q2b170abwwnys6v7r9lz4-psysh-0.12.22
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512207-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/080c3f7rgk1ds1qnp5w55hgqfswyf7i7-psysh-0.12.22
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512207-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fd47bhad3sh0rmbkzyx67kz86k4hd74g-psysh-0.12.22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- psysh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- psysh

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- psysh

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- psysh
