From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tree-sitter-zeek: 0.2.9 -> 0.2.11; zeekscript: 1.3.2-unstable-2025-09-29 -> 1.3.2-unstable-2025-11-10
Date: Wed, 12 Nov 2025 23:24:07 +0000
Message-ID: <458965.c3524311173@nixpkgs.nixlore.dev>
In-Reply-To: <458965@nixpkgs.nixlore.dev>
References: <458965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458965#issuecomment-3524311173
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458965`
Commit: [`02d6428b08e3f2453f2ee75ffe40f76fff365498`](https://github.com/NixOS/nixpkgs/commit/02d6428b08e3f2453f2ee75ffe40f76fff365498) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/02d6428b08e3f2453f2ee75ffe40f76fff365498..pull/458965/head))
Merge: [`74965ce539538bbe3f4ee614ddc5f563dc4b5f0c`](https://github.com/NixOS/nixpkgs/commit/74965ce539538bbe3f4ee614ddc5f563dc4b5f0c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19314904618

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458965-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rl3ybisykwiaq2m53511z2hwnidc7w6z-python3.12-tree-sitter-zeek-0.2.11 \
  /nix/store/4kf80np82bff9gvlk4fxf830mb98ndnc-python3.12-tree-sitter-zeek-0.2.11-dist \
  /nix/store/7bkc8vz5s7p4bilg3wj7v6zdhvsk31fl-python3.13-tree-sitter-zeek-0.2.11 \
  /nix/store/rhqg24vbjdqj1y2l9j25apbmcmnmnhmp-python3.13-tree-sitter-zeek-0.2.11-dist \
  /nix/store/i4x8wgaxwrhmmcjnc20fc81gyf90gaf9-zeekscript-1.3.2-unstable-2025-11-10 \
  /nix/store/xk2ry5wkarhhkfkp2g2l7s3lirmhn620-zeekscript-1.3.2-unstable-2025-11-10-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458965-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ah0iy6mr9bqpl7jw4h335alqzfvfyfay-python3.12-tree-sitter-zeek-0.2.11 \
  /nix/store/q8scimp3fh2hxgkniwsis3ax31mcga7c-python3.12-tree-sitter-zeek-0.2.11-dist \
  /nix/store/h2yrn0dcskaqvw3m43481ijkb79a0kdz-python3.13-tree-sitter-zeek-0.2.11 \
  /nix/store/b1ghlni6hbx9i4nr089w3jh7g4wk70d6-python3.13-tree-sitter-zeek-0.2.11-dist \
  /nix/store/6iqshrcgam2kkfi5s33pa8ppgnk7jhkl-zeekscript-1.3.2-unstable-2025-11-10 \
  /nix/store/2bhvg6b89f3alzydrkj7lifcbncgb6gr-zeekscript-1.3.2-unstable-2025-11-10-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458965-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f3i0ihgl3siq6m1xck8rm239rh44svpj-python3.12-tree-sitter-zeek-0.2.11 \
  /nix/store/7gl1ilm9fhxx6q5qxmlpdsyv2sfbq690-python3.12-tree-sitter-zeek-0.2.11-dist \
  /nix/store/vhgdpa41yxhhavxj9bvs65yd031f7c23-python3.13-tree-sitter-zeek-0.2.11 \
  /nix/store/hf531kja31kvlwlr35mn3xv1rks0gmrf-python3.13-tree-sitter-zeek-0.2.11-dist \
  /nix/store/5zjk7wl62swys90yplmmxqbxq3axa2vm-zeekscript-1.3.2-unstable-2025-11-10 \
  /nix/store/dz71mh393pf2fhiicvxq5h0dwdfy169j-zeekscript-1.3.2-unstable-2025-11-10-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458965-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nnh1d9h80xsi3xl82nvyk1v32xxjc1v9-python3.12-tree-sitter-zeek-0.2.11 \
  /nix/store/vqs92d5602x7cfsxs4j5g6qiacnjhy25-python3.12-tree-sitter-zeek-0.2.11-dist \
  /nix/store/q6anckrlhl376y6wcdd0pwyaqmgzd8nz-python3.13-tree-sitter-zeek-0.2.11 \
  /nix/store/9pc4i58r7nmp9vb9id6pcxwijxsi082p-python3.13-tree-sitter-zeek-0.2.11-dist \
  /nix/store/8ka9mfgjccc0q3zdzm0avka8a1xv720l-zeekscript-1.3.2-unstable-2025-11-10 \
  /nix/store/ccxlbywc4xvrmqpb34lx4cxpx88wdpal-zeekscript-1.3.2-unstable-2025-11-10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.tree-sitter-zeek
- python312Packages.tree-sitter-zeek.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- zeekscript
- zeekscript.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.tree-sitter-zeek
- python312Packages.tree-sitter-zeek.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- zeekscript
- zeekscript.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python312Packages.tree-sitter-zeek
- python312Packages.tree-sitter-zeek.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- zeekscript
- zeekscript.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python312Packages.tree-sitter-zeek
- python312Packages.tree-sitter-zeek.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- zeekscript
- zeekscript.dist
