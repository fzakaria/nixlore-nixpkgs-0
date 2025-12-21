From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.nvchecker: 2.19 -> 2.20
Date: Sun, 21 Dec 2025 17:46:38 +0000
Message-ID: <473030.c3679171284@nixpkgs.nixlore.dev>
In-Reply-To: <473030@nixpkgs.nixlore.dev>
References: <473030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473030#issuecomment-3679171284
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473030`
Commit: [`1553af6545dc46e0eaf44d3bc3e95cec96777cc6`](https://github.com/NixOS/nixpkgs/commit/1553af6545dc46e0eaf44d3bc3e95cec96777cc6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1553af6545dc46e0eaf44d3bc3e95cec96777cc6..pull/473030/head))
Merge: [`3330e57d803850cf303b96a50379be35763ddbac`](https://github.com/NixOS/nixpkgs/commit/3330e57d803850cf303b96a50379be35763ddbac)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20413433285

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473030-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xisnkf5qhkl7dn46d0zd9a396m3mkjsr-nvfetcher-0.7.0.0 \
  /nix/store/jcvb3xqmhwra54c3g4als4p1x5pcjc0f-nvfetcher-0.7.0.0-doc \
  /nix/store/x86318ic57f0swv8vf5d24438amc2bjj-python3.13-nvchecker-2.20 \
  /nix/store/pmmy8sq0d715smi7z4g5vc3c2dg8bzvx-python3.13-nvchecker-2.20-dist \
  /nix/store/9rpl15r85mqa7vgd51580h0px6hyaxpj-nvfetcher-0.7.0.0 \
  /nix/store/8l9q9xsb6j2b5spddiawq6l6w2ilyasp-python3.12-nvchecker-2.20 \
  /nix/store/h99mzwb3f9l8p5zdm96lz7hw41zgac70-python3.12-nvchecker-2.20-dist \
  /nix/store/fmpsfdhihdamzv1pfv1gapfj2h49766v-python3.13-nvchecker-2.20 \
  /nix/store/1ac7pmz8l91xb619fyir4rijzwj06qcx-python3.13-nvchecker-2.20-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473030-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ydhvqgw0ckdc4s8h95f37b5ybw79jkiv-nvfetcher-0.7.0.0 \
  /nix/store/9054figalzldva1qyjx3qb6qlj6cpzgm-nvfetcher-0.7.0.0-doc \
  /nix/store/glqiwgf88dfg89k7fhbkgf47fi35vbkq-python3.13-nvchecker-2.20 \
  /nix/store/3hjjrqkmmzkiapby7vna58h28rk1xc88-python3.13-nvchecker-2.20-dist \
  /nix/store/4aaqmvmn0zk073cw93gl03nks78k9qc0-nvfetcher-0.7.0.0 \
  /nix/store/f9d59ysv1yypn6cs7hc1rsv85fippgdd-python3.12-nvchecker-2.20 \
  /nix/store/2g4nal1hi5phaac5yaqyh419pfch9dpb-python3.12-nvchecker-2.20-dist \
  /nix/store/x7cchb3p07gz1lbg2jq3v7s4qain5ynn-python3.13-nvchecker-2.20 \
  /nix/store/pa3sn42q7w4bclq4y07ym98ib98rvf9p-python3.13-nvchecker-2.20-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473030-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/r2hzzyfcr6k5yhxzjcwdlrpvxmjxxhw6-nvfetcher-0.7.0.0 \
  /nix/store/an436pmlc2xm7p2gyc9pljzvyygna9nd-nvfetcher-0.7.0.0-doc \
  /nix/store/jr7yd5hnay9savs385bc7dmszzkbqwrh-python3.13-nvchecker-2.20 \
  /nix/store/agibixl286072mnshwywiarjgs5y47xj-python3.13-nvchecker-2.20-dist \
  /nix/store/53sqmgjj6796iv3n7kd9i97ww6zip6aj-nvfetcher-0.7.0.0 \
  /nix/store/lpplfy6d76kd4rjjl9chd62mrvzkw7ls-python3.12-nvchecker-2.20 \
  /nix/store/ha8ynlxlqq9pz573l292kwrgqjxz3yga-python3.12-nvchecker-2.20-dist \
  /nix/store/n1cfzvavl0gs9whi50bln9wci5zidlvl-python3.13-nvchecker-2.20 \
  /nix/store/b243vk7x4qprjy3a4zi7v9cdsrfx0g50-python3.13-nvchecker-2.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473030-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hpy6vnxivijpsvqi3fd715wy4kifilq4-nvfetcher-0.7.0.0 \
  /nix/store/95aa88ggi4a7z6c59slp7c13pb16i7jf-nvfetcher-0.7.0.0-doc \
  /nix/store/0gfdx55r2mc19kw1y8q0ninzrdlznvaa-python3.13-nvchecker-2.20 \
  /nix/store/pv5sa205sz8h7pnyf8ns1m84dqcxw36z-python3.13-nvchecker-2.20-dist \
  /nix/store/vvvrm8nj3giqa33542h1kjwkcyr1fz0z-nvfetcher-0.7.0.0 \
  /nix/store/n37gslcsq55q89sdd2shx4z06jzbs3ig-python3.12-nvchecker-2.20 \
  /nix/store/3ci077qszr46qkiznf8581b0gxzjp9ii-python3.12-nvchecker-2.20-dist \
  /nix/store/6i4dr894z3js9jms554h0x1yn0ny0q79-python3.13-nvchecker-2.20 \
  /nix/store/5z775jjn9i04is853ib57hq6lkc1qm1x-python3.13-nvchecker-2.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 9 packages built:

- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- nvchecker
- nvchecker.dist
- nvfetcher
- python312Packages.nvchecker
- python312Packages.nvchecker.dist
- python313Packages.nvchecker
- python313Packages.nvchecker.dist
