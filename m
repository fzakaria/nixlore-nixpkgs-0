From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] zscaler-cacert: init at 2025-02-02
Date: Sat, 27 Dec 2025 23:36:44 +0000
Message-ID: <474641.c3694297435@nixpkgs.nixlore.dev>
In-Reply-To: <474641@nixpkgs.nixlore.dev>
References: <474641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474641#issuecomment-3694297435
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474641`
Commit: [`64fee66fbda57ea6c196be2423ccec3c43f58d6c`](https://github.com/NixOS/nixpkgs/commit/64fee66fbda57ea6c196be2423ccec3c43f58d6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/64fee66fbda57ea6c196be2423ccec3c43f58d6c..pull/474641/head))
Merge: [`88dc2c30bf7120c4dac99148d54236281fb2c4ac`](https://github.com/NixOS/nixpkgs/commit/88dc2c30bf7120c4dac99148d54236281fb2c4ac)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20545820589

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474641-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ccyz0zp2s0q15b6w7kjf83mpqfrw471b-zscaler-cacert-0-unstable-2025-02-02
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474641-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c4wfr0z39af644bjhpaqi9asbrcah5ad-zscaler-cacert-0-unstable-2025-02-02
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474641-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5ljyb3kd3f962xvsr7qp5a8rvbnm3hwj-zscaler-cacert-0-unstable-2025-02-02
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474641-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gwkijsjjpx0s5y3clmzwc2yycisaa1sj-zscaler-cacert-0-unstable-2025-02-02
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zscaler-cacert

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zscaler-cacert

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zscaler-cacert

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zscaler-cacert
