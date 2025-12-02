From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] ledger-web: regenerate lockfile, use ruby_3_4
Date: Tue, 02 Dec 2025 22:31:37 +0000
Message-ID: <467293.c3604227936@nixpkgs.nixlore.dev>
In-Reply-To: <467293@nixpkgs.nixlore.dev>
References: <467293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467293#issuecomment-3604227936
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467293`
Commit: [`a09696fd573b87a144a7968d8479acf37a0f4200`](https://github.com/NixOS/nixpkgs/commit/a09696fd573b87a144a7968d8479acf37a0f4200) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a09696fd573b87a144a7968d8479acf37a0f4200..pull/467293/head))
Merge: [`c323395b171d13fe4fc453247fa5256a8dc6820b`](https://github.com/NixOS/nixpkgs/commit/c323395b171d13fe4fc453247fa5256a8dc6820b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19875583520

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467293-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bviskzkrpbyys28m9nb75aybhrss71nw-ledger_web-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467293-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/iamsybkahq5rh2m1kml0ixc5ps9hma64-ledger_web-1.5.2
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
