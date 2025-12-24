From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] osmtogeojson: regnerate lockfile, run tests
Date: Wed, 24 Dec 2025 02:47:04 +0000
Message-ID: <473744.c3688476083@nixpkgs.nixlore.dev>
In-Reply-To: <473744@nixpkgs.nixlore.dev>
References: <473744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473744#issuecomment-3688476083
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473744`
Commit: [`8b4c7d7b26cdabce8d6691d72c741c8fb161cf66`](https://github.com/NixOS/nixpkgs/commit/8b4c7d7b26cdabce8d6691d72c741c8fb161cf66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b4c7d7b26cdabce8d6691d72c741c8fb161cf66..pull/473744/head))
Merge: [`f77f23b3269164cddc4e402c66809462989d60ee`](https://github.com/NixOS/nixpkgs/commit/f77f23b3269164cddc4e402c66809462989d60ee)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20476676741

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473744-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ndsbmq93z1vp2xlg7xqlq0n1haqy8w2v-osmtogeojson-3.0.0-beta.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473744-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rvjgawvahnxspwyk3yaba4a9spzijv00-osmtogeojson-3.0.0-beta.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473744-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zpvq0i1ax458jnfn753nlk228mz2jqc3-osmtogeojson-3.0.0-beta.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473744-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bm685sqwi39mshs5gz2zn022h81zp37k-osmtogeojson-3.0.0-beta.5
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
