From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caido: 0.53.1 -> 0.55.1
Date: Mon, 02 Feb 2026 13:33:19 +0000
Message-ID: <483724.c3835152470@nixpkgs.nixlore.dev>
In-Reply-To: <483724@nixpkgs.nixlore.dev>
References: <483724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483724#issuecomment-3835152470
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483724`
Commit: [`9eacf1415b8bf74a0c3afd75d743e8d5a5cda86e`](https://github.com/NixOS/nixpkgs/commit/9eacf1415b8bf74a0c3afd75d743e8d5a5cda86e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9eacf1415b8bf74a0c3afd75d743e8d5a5cda86e..pull/483724/head))
Merge: [`b712dd99445f12370245df599e5ddcc7f7aea059`](https://github.com/NixOS/nixpkgs/commit/b712dd99445f12370245df599e5ddcc7f7aea059)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21591839411

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483724-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b33v67j78kqyqrzd57q05vl59vrjbvjd-caido-0.55.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-483724-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pmj6dh0q4p2bi4wmbb6g73gqhhxhbshc-caido-0.55.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483724-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sg3hn08mz7zh4frqfhfzaj61wsl2b5zn-caido-0.55.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-483724-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c0iff5m9yp3yi34fk3s1m2zfs7hndabq-caido-0.55.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- caido

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- caido

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- caido

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- caido
