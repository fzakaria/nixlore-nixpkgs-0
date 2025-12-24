From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] osmtogeojson: regnerate lockfile, run tests
Date: Wed, 24 Dec 2025 02:56:36 +0000
Message-ID: <473747.c3688491430@nixpkgs.nixlore.dev>
In-Reply-To: <473747@nixpkgs.nixlore.dev>
References: <473747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473747#issuecomment-3688491430
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473747`
Commit: [`cc370acc9a7c3606f9101ba24bcc439541d968cc`](https://github.com/NixOS/nixpkgs/commit/cc370acc9a7c3606f9101ba24bcc439541d968cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc370acc9a7c3606f9101ba24bcc439541d968cc..pull/473747/head))
Merge: [`300dacabee6437a26aa256b611675244630d5a15`](https://github.com/NixOS/nixpkgs/commit/300dacabee6437a26aa256b611675244630d5a15)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20476826017

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473747-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/31m63kgp525h4rmxkqargk5l55cqj3n1-osmtogeojson-3.0.0-beta.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473747-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yk40ax5r2x5vcra3x6zw1azdnmgd4gfy-osmtogeojson-3.0.0-beta.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473747-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2dwbh1jvqag8zkyhjxlg589j2vyj9r9s-osmtogeojson-3.0.0-beta.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473747-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d24ffgr9bpcn94jir7kanfz8gcl61cay-osmtogeojson-3.0.0-beta.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- osmtogeojson

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- osmtogeojson

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- osmtogeojson

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- osmtogeojson
