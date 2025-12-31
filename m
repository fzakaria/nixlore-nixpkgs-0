From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boxfort: 0.1.4 -> 0.1.5; criterion: 2.4.2 -> 2.4.3
Date: Wed, 31 Dec 2025 02:00:00 +0000
Message-ID: <455711.c3701193615@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711#issuecomment-3701193615
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455711`
Commit: [`56e9b39daca0f65e4d0f2cd06a41eb24e4d9f7ba`](https://github.com/NixOS/nixpkgs/commit/56e9b39daca0f65e4d0f2cd06a41eb24e4d9f7ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56e9b39daca0f65e4d0f2cd06a41eb24e4d9f7ba..pull/455711/head))
Merge: [`14e18e431d272b07818c9355282445800968fa50`](https://github.com/NixOS/nixpkgs/commit/14e18e431d272b07818c9355282445800968fa50)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20608156481

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455711-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x6abkjfa0zs6ggnisqdb42lhy4zp6dq7-boxfort-0.1.5 \
  /nix/store/hh5knvvh4nzm65aqz17v5jnca5qd9ffz-boxfort-0.1.5-dev \
  /nix/store/kwgi2ah6i5797fk8b034crza999w95rk-criterion-2.4.3 \
  /nix/store/1dxp1jbhp080a8i4kjzpc6sb42mlp1ig-criterion-2.4.3-dev \
  /nix/store/b5p8bza105m5bp33n9pzpgdh3yngr65s-or-tools-9.14 \
  /nix/store/p6k4na6jpizprd03c9w9krvl5dk4j67r-or-tools-9.14-python \
  /nix/store/5zyrjkam9g3r8g53fgjhai0w4c45zm1z-or-tools-9.14-python \
  /nix/store/jngc85va2hjb9ff5d8kj68mryqnbbzgv-scipopt-gcg-372-unstable-2025-10-11 \
  /nix/store/1i227yv9y2h229n1xjwmm0bswqljyvin-scipopt-scip-9.2.4 \
  /nix/store/p2c823hyf91mw26sqh6j91f7imxk66yq-scipopt-ug-1.0.0-beta6 \
  /nix/store/dsf079yrz83f7yh6nyli2vwsnj7im32v-siril-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-455711-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/91lpvljagbhby0hl1xb7l7dwd5jnv0y1-boxfort-0.1.5 \
  /nix/store/5kp1vmwhy6wrgspx9w4ixl8ny0ag3mzj-boxfort-0.1.5-dev \
  /nix/store/rdhz7vcdsp2czbw0xa102b3f5wphgqjk-criterion-2.4.3 \
  /nix/store/i8ipxxdf74vic8nrnr4s1iy6v7j3mdbg-criterion-2.4.3-dev \
  /nix/store/ll80hhmbqvr8i8ns4vdm3sq4fgic241m-or-tools-9.14 \
  /nix/store/3r4xjc27vjvjznyy6mfvpybhkjk5jrgn-or-tools-9.14-python \
  /nix/store/cldyfvyrqry8hx3qdvzlnz6qbj29gxsh-or-tools-9.14-python \
  /nix/store/m5i8kjyjrladg4aks8calgc7kqpr838z-scipopt-gcg-372-unstable-2025-10-11 \
  /nix/store/7l335kbm5xwghlkl83xbsdi1aks1pzam-scipopt-scip-9.2.4 \
  /nix/store/k9ahsgpy5xfy8padp5grpx9jrrxzjf08-scipopt-ug-1.0.0-beta6 \
  /nix/store/1z7h7kgdb3rd727l8xjpf9k4gxbcksvk-siril-1.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455711-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2jb2323mvqcfzqbnzka2wp96lr8fr0f7-boxfort-0.1.5 \
  /nix/store/l7wq4zk19gddw4gdyddjh4yjpv9d5jly-boxfort-0.1.5-dev \
  /nix/store/z3m85admlc0bmiffpxba9bwyx3f8pfr4-criterion-2.4.3 \
  /nix/store/lfhwl2n05crcfp8n909jw44c87zrnyhd-criterion-2.4.3-dev
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-455711-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kqzgqpb11q8i09jbhdsmvk16gby3crg4-boxfort-0.1.5 \
  /nix/store/i57w3f4plc93v8k1r68mda6zzicvs87v-boxfort-0.1.5-dev \
  /nix/store/4907svg9jh9lwwlb891z1wlnaaqgggw0-criterion-2.4.3 \
  /nix/store/bkgn9z102clal8g8q0bzfgpbcmxhrv6r-criterion-2.4.3-dev
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 11 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril

---

Error logs: `x86_64-linux`

openroad
<pre> 1325 |              block-&gt;dbuAreaToMicrons(stdInstsArea_));
      |                                      ^~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1331:38: error: &#x27;macroInstsArea_&#x27; was not declared in this scope
 1331 |              block-&gt;dbuAreaToMicrons(macroInstsArea_));
      |                                      ^~~~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp: At global scope:
/build/source/src/gpl/src/placerBase.cpp:1345:9: error: no declaration matches &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
 1345 | int64_t PlacerBase::macroInstsArea() const
      |         ^~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1345:9: note: no functions named &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
/build/source/src/gpl/src/placerBase.h:378:7: note: &#x27;class gpl::PlacerBase&#x27; defined here
  378 | class PlacerBase
      |       ^~~~~~~~~~
make[2]: *** [src/gpl/CMakeFiles/gpl.dir/build.make:161: src/gpl/CMakeFiles/gpl.dir/src/placerBase.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:5275: src/gpl/CMakeFiles/gpl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 92%] Built target cts_py
[ 92%] Built target rmp
[ 95%] Built target drt_lib
make: *** [Makefile:146: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openroad

  :white_check_mark: 11 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-gcg
- scipopt-scip
- scipopt-ug
- siril

---

Error logs: `aarch64-linux`

openroad
<pre> 1325 |              block-&gt;dbuAreaToMicrons(stdInstsArea_));
      |                                      ^~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1331:38: error: &#x27;macroInstsArea_&#x27; was not declared in this scope
 1331 |              block-&gt;dbuAreaToMicrons(macroInstsArea_));
      |                                      ^~~~~~~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp: At global scope:
/build/source/src/gpl/src/placerBase.cpp:1345:9: error: no declaration matches &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
 1345 | int64_t PlacerBase::macroInstsArea() const
      |         ^~~~~~~~~~
/build/source/src/gpl/src/placerBase.cpp:1345:9: note: no functions named &#x27;int64_t gpl::PlacerBase::macroInstsArea() const&#x27;
/build/source/src/gpl/src/placerBase.h:378:7: note: &#x27;class gpl::PlacerBase&#x27; defined here
  378 | class PlacerBase
      |       ^~~~~~~~~~
make[2]: *** [src/gpl/CMakeFiles/gpl.dir/build.make:161: src/gpl/CMakeFiles/gpl.dir/src/placerBase.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:5275: src/gpl/CMakeFiles/gpl.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 91%] Built target rmp
[ 94%] Built target drt_lib
make: *** [Makefile:146: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

  :white_check_mark: 4 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- openroad
- or-tools
- or-tools.python (python313Packages.ortools, python313Packages.ortools.python)
- python312Packages.ortools (python312Packages.ortools.python)
- scipopt-scip
- scipopt-ug

  :white_check_mark: 4 packages built:

- boxfort
- boxfort.dev
- criterion
- criterion.dev
