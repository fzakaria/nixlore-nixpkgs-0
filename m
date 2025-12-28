From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-binstall: 1.16.5 -> 1.16.6
Date: Sun, 28 Dec 2025 23:19:16 +0000
Message-ID: <474903.c3695128270@nixpkgs.nixlore.dev>
In-Reply-To: <474903@nixpkgs.nixlore.dev>
References: <474903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474903#issuecomment-3695128270
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474903`
Commit: [`bc419dccc211d0bd350fbf44cbae6760732e380c`](https://github.com/NixOS/nixpkgs/commit/bc419dccc211d0bd350fbf44cbae6760732e380c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc419dccc211d0bd350fbf44cbae6760732e380c..pull/474903/head))
Merge: [`0e1fe92199d66b6cd093fc126abc2c596bac2c13`](https://github.com/NixOS/nixpkgs/commit/0e1fe92199d66b6cd093fc126abc2c596bac2c13)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20560698938

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474903-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kfhva74y7kh61pccgvf75ycv04k11wpv-cargo-binstall-1.16.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474903-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x6yzgqd1bnsibs37xxws93bszxxmpbxf-cargo-binstall-1.16.6
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474903-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3mnxqr50729f8f1ppdjjr32c9vig7his-cargo-binstall-1.16.6
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474903-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2lxmcm7bm1bf6h8cr1nmxbdskwg1gvf6-cargo-binstall-1.16.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-binstall
