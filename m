From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: add packaging info and fix install dir
Date: Sun, 26 Apr 2026 02:37:58 +0000
Message-ID: <484258.c4321100367@nixpkgs.nixlore.dev>
In-Reply-To: <484258@nixpkgs.nixlore.dev>
References: <484258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484258#issuecomment-4321100367
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484258`
Commit: [`fb4eccca212b6bbe24110b1e0d626077a383a61d`](https://github.com/NixOS/nixpkgs/commit/fb4eccca212b6bbe24110b1e0d626077a383a61d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb4eccca212b6bbe24110b1e0d626077a383a61d..pull/484258/head))
Merge: [`72080feec231b2c12b17cbdf4127a51c6de61afb`](https://github.com/NixOS/nixpkgs/commit/72080feec231b2c12b17cbdf4127a51c6de61afb)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24946219393

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484258-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p9shxi9254pfkgxvmi586s1fnvz84pv4-sonarr-4.0.17.2952
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-484258-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w90p3ardjfh5b0s12sc3wxqx2dhjfciw-sonarr-4.0.17.2952
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484258-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4gz13nb6hg2i1xlyqg8zw8gj4crp07lg-sonarr-4.0.17.2952
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-484258-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wy2j94cciqq0rxhzslbp5cgs489yfvv3-sonarr-4.0.17.2952
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonarr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sonarr

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- sonarr

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- sonarr
