From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleitk: 2.5.3 -> 2.5.4
Date: Sun, 26 Apr 2026 22:25:17 +0000
Message-ID: <512886.c4323191325@nixpkgs.nixlore.dev>
In-Reply-To: <512886@nixpkgs.nixlore.dev>
References: <512886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512886#issuecomment-4323191325
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512886`
Commit: [`a3bcbdd0c8576a93b8703b7e4e3686dc6266a0da`](https://github.com/NixOS/nixpkgs/commit/a3bcbdd0c8576a93b8703b7e4e3686dc6266a0da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3bcbdd0c8576a93b8703b7e4e3686dc6266a0da..pull/512886/head))
Merge: [`7e2989f79f58fcf4396600990ea386c981a56488`](https://github.com/NixOS/nixpkgs/commit/7e2989f79f58fcf4396600990ea386c981a56488)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24966167720

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512886-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/f7xl63icia8dd2fmwnk4gpvqivgq17xl-python3.13-medpy-0.5.2 \
  /nix/store/597qnlrmihk4rv1abhw67l968xb9q7vj-python3.13-medpy-0.5.2-dist \
  /nix/store/nk1gyqmvwl7q1j17ga8bw2khc8rmg910-python3.13-medvol-0.0.20 \
  /nix/store/z9d2q2fawjbp8zxvx8ab1262dacq4x1i-python3.13-medvol-0.0.20-dist \
  /nix/store/2d2jqv372z2pjs9bb2afzf6rp0vqikzf-python3.13-napari-nifti-0.0.17 \
  /nix/store/aijvydz31jspw9k0d03av4lh5m0352b4-python3.13-napari-nifti-0.0.17-dist \
  /nix/store/0x417lzx9j17wxbncg8zhfl2hsydhz5h-python3.13-pymedio-0.2.14 \
  /nix/store/c45zl223aqri8fh4vhnniqp88zqfx719-python3.13-pymedio-0.2.14-dist \
  /nix/store/3r12v3654qwsjvhfagl75vvlqbw42wdb-python3.13-pyradiomics-3.1.0 \
  /nix/store/sk84arhh88l5kw6v74inqh71y62ggpvf-python3.13-pyradiomics-3.1.0-dist \
  /nix/store/lg26bsy8mrpi55vm84qk7ga40zdd0za4-python3.13-simpleitk-2.5.4 \
  /nix/store/9mssm29p53j6wlsh73whlghql1kbil0n-python3.13-simpleitk-2.5.4-dist \
  /nix/store/2j8n6q9w7cspnmkp22i619csagjipfg7-python3.14-medpy-0.5.2 \
  /nix/store/xbhzwkf359i1vzzrxmgp6wflvsbnwm6c-python3.14-medpy-0.5.2-dist \
  /nix/store/by47mw56smhw26nqpgr9gc1fn9f1bs4z-python3.14-medvol-0.0.20 \
  /nix/store/wd6i7qgpji0gf9indcac7hlqqivlf65g-python3.14-medvol-0.0.20-dist \
  /nix/store/zyz918xyp196hnk41pvcsmqi4n95ray5-python3.14-napari-nifti-0.0.17 \
  /nix/store/mp7jyx0imi50vdplcnch4dph8hsvkcxq-python3.14-napari-nifti-0.0.17-dist \
  /nix/store/zkc6b667lr2lci9cihv738nl2ig28pa1-python3.14-pymedio-0.2.14 \
  /nix/store/n0c0f9l6m9qb982bij19iwmbjp9f1j80-python3.14-pymedio-0.2.14-dist \
  /nix/store/6kf8b6sm8i1k4fw9516s7zdy2flnz5ly-python3.14-pyradiomics-3.1.0 \
  /nix/store/nmiks8rnsz18wzabvgacn9dizmid5jr7-python3.14-pyradiomics-3.1.0-dist \
  /nix/store/7hq0kkfkw0myr6cyhdn19alm2s3vi1ka-python3.14-simpleitk-2.5.4 \
  /nix/store/mgsrdv00ijwr726cff6scpvbxj7b9qrm-python3.14-simpleitk-2.5.4-dist \
  /nix/store/vq3ij2x5h1wmmzfp6rgr5vhp2pk6xhdm-python3.14-torchio-0.21.2 \
  /nix/store/km5x67c1wjg7ripw02w3bbb1xg40grk9-python3.14-torchio-0.21.2-dist \
  /nix/store/20zc205ylhn0lh7snmq320k530nx3x4l-simpleitk-2.5.4
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.torchio
- python313Packages.torchio.dist

  :white_check_mark: 27 packages built:

- python313Packages.medpy
- python313Packages.medpy.dist
- python313Packages.medvol
- python313Packages.medvol.dist
- python313Packages.napari-nifti
- python313Packages.napari-nifti.dist
- python313Packages.pymedio
- python313Packages.pymedio.dist
- python313Packages.pyradiomics
- python313Packages.pyradiomics.dist
- python313Packages.simpleitk
- python313Packages.simpleitk.dist
- python314Packages.medpy
- python314Packages.medpy.dist
- python314Packages.medvol
- python314Packages.medvol.dist
- python314Packages.napari-nifti
- python314Packages.napari-nifti.dist
- python314Packages.pymedio
- python314Packages.pymedio.dist
- python314Packages.pyradiomics
- python314Packages.pyradiomics.dist
- python314Packages.simpleitk
- python314Packages.simpleitk.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- simpleitk

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
