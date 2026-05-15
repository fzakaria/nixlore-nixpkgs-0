From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dim.frontend: regenerate lockfile
Date: Fri, 15 May 2026 01:37:59 +0000
Message-ID: <520272.c4456129856@nixpkgs.nixlore.dev>
In-Reply-To: <520272@nixpkgs.nixlore.dev>
References: <520272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520272#issuecomment-4456129856
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520272`
Commit: [`5ad7e468ef01b5587e3779735ef9e6ce10a1aec0`](https://github.com/NixOS/nixpkgs/commit/5ad7e468ef01b5587e3779735ef9e6ce10a1aec0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ad7e468ef01b5587e3779735ef9e6ce10a1aec0..pull/520272/head))
Merge: [`b9b13ed8c708e8297725cb3039132c4e5de87ede`](https://github.com/NixOS/nixpkgs/commit/b9b13ed8c708e8297725cb3039132c4e5de87ede)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25894937711

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520272-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1kjdi9fw7gfps85v3jgw6rjr7n2f7fz4-dim-0-unstable-2025-09-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520272-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y975bnrv016z54zwfnhyap138wxiq58a-dim-0-unstable-2025-09-21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520272-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qgbif12s7glrd27rx2xxkmxprvzbwbl0-dim-0-unstable-2025-09-21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520272-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a7y6aidn2v4swmxi9x2aa2w5kf74bl0n-dim-0-unstable-2025-09-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- dim
