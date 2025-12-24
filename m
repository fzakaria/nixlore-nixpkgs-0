From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmtogeojson: regnerate lockfile, run tests
Date: Wed, 24 Dec 2025 02:29:09 +0000
Message-ID: <466677.c3688451174@nixpkgs.nixlore.dev>
In-Reply-To: <466677@nixpkgs.nixlore.dev>
References: <466677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466677#issuecomment-3688451174
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466677`
Commit: [`18d2bcef8042ef5d1af94349537df6931650c181`](https://github.com/NixOS/nixpkgs/commit/18d2bcef8042ef5d1af94349537df6931650c181) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18d2bcef8042ef5d1af94349537df6931650c181..pull/466677/head))
Merge: [`b5b3ec1a8070d96f6116b7427fb8a6cd04412c8d`](https://github.com/NixOS/nixpkgs/commit/b5b3ec1a8070d96f6116b7427fb8a6cd04412c8d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20476439673

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466677-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/33b6i4pqhrgyszf61hlgy7dwn736g8sx-osmtogeojson-3.0.0-beta.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466677-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/cblmmgvvfg68bz7dn91ysxk6rhbyxlvy-osmtogeojson-3.0.0-beta.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466677-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0zbfsa53z89pdygdzm6s04qm2n6wa46z-osmtogeojson-3.0.0-beta.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466677-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p5f650g2gzsimqbi4idqj16n5l98r6iy-osmtogeojson-3.0.0-beta.5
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
