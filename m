From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Tue, 17 Mar 2026 21:39:04 +0000
Message-ID: <494226.c4078157568@nixpkgs.nixlore.dev>
In-Reply-To: <494226@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-4078157568
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494226`
Commit: [`4ab8ef78eca226ccb0d2e9a6eddb32e6918cefb8`](https://github.com/NixOS/nixpkgs/commit/4ab8ef78eca226ccb0d2e9a6eddb32e6918cefb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ab8ef78eca226ccb0d2e9a6eddb32e6918cefb8..pull/494226/head))
Merge: [`ba0d80404fb5b327bd13b8aec119fb914238e89d`](https://github.com/NixOS/nixpkgs/commit/ba0d80404fb5b327bd13b8aec119fb914238e89d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23217340965

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494226-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bzffc1pbhc1p4awf606qs3y4484gacqx-nixpkgs-manual-26.05 \
  /nix/store/8q92rq3gpmk9f9awqncqn4zzsc4ji9i1-octave-11.1.0-image-2.18.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494226-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yyphkikcq01g9wss83nkpi6xg2d1ncj4-nixpkgs-manual-26.05 \
  /nix/store/m1d54qf0appf66plghgn13g4zfzlz8xn-octave-11.1.0-image-2.18.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-494226-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nh260nl4yxj1mdnw1hsb2jz2i7fyi15y-nixpkgs-manual-26.05 \
  /nix/store/mis9dhahb3smhgimnzraqldhqhz62y29-octave-11.1.0-image-2.18.2
```
---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- octavePackages.image

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- octavePackages.image

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- octavePackages.image
