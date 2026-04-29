From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 147.0.7727.116 -> 147.0.7727.137
Date: Wed, 29 Apr 2026 22:04:39 +0000
Message-ID: <514873.c4347874638@nixpkgs.nixlore.dev>
In-Reply-To: <514873@nixpkgs.nixlore.dev>
References: <514873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514873#issuecomment-4347874638
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514873`
Commit: [`22d22adfb06949e9a085373b406632c2de3e9440`](https://github.com/NixOS/nixpkgs/commit/22d22adfb06949e9a085373b406632c2de3e9440) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22d22adfb06949e9a085373b406632c2de3e9440..pull/514873/head))
Merge: [`c6111d09cc58afc314bd29f5e68facb54a487c9c`](https://github.com/NixOS/nixpkgs/commit/c6111d09cc58afc314bd29f5e68facb54a487c9c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25136054670

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514873-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/05569c14g4x08b0h521wzkdc4m8qhmga-google-chrome-147.0.7727.137 \
  /nix/store/jyl2i92ycq1pz3bairaxr2r1d0jr8al5-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514873-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rdhbfj1a925ibp4bc130phnhsil0vkcx-google-chrome-147.0.7727.138 \
  /nix/store/1cbz1442m6aan2bmgy38r69iiszg2rbr-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514873-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hfyl8bfa5kxywslp18950iaky6pz6z77-google-chrome-147.0.7727.138 \
  /nix/store/5974mz9zwicw9s8cpzjig9ia952g77bd-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
