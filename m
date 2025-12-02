From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] ledger-web: migrate to by-name, regenerate lockfile, use ruby_3_4
Date: Tue, 02 Dec 2025 22:33:30 +0000
Message-ID: <467294.c3604232295@nixpkgs.nixlore.dev>
In-Reply-To: <467294@nixpkgs.nixlore.dev>
References: <467294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467294#issuecomment-3604232295
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467294`
Commit: [`99fb8b732899d51297a594d3cc27bda2c70d1d1f`](https://github.com/NixOS/nixpkgs/commit/99fb8b732899d51297a594d3cc27bda2c70d1d1f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99fb8b732899d51297a594d3cc27bda2c70d1d1f..pull/467294/head))
Merge: [`7feba4f008babfd1b5aa72636d6f53c0e90a8f66`](https://github.com/NixOS/nixpkgs/commit/7feba4f008babfd1b5aa72636d6f53c0e90a8f66)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19875587445

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467294-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5m6fl7x21a6yqfq62b8f3hfw7qk42fhi-ledger_web-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467294-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v0dpfip3m4hlgyy2da2b7hvamzcmqi8y-ledger_web-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ledger-web

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ledger-web

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
