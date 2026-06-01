From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsoap: 2.8.108 -> 2.8.142
Date: Mon, 01 Jun 2026 15:10:40 +0000
Message-ID: <526594.c4593903896@nixpkgs.nixlore.dev>
In-Reply-To: <526594@nixpkgs.nixlore.dev>
References: <526594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526594#issuecomment-4593903896
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526594`
Commit: `c43688dc45b198799f7e7d47b3c4d57030620ba3`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- htcondor

  :x: 1 package failed to build:

- ns-3

  :white_check_mark: 48 packages built:

- apfelgrid
- applgrid
- davix-copy
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- gsoap
- hepmc3
- herwig
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- python314Packages.fsspec-xrootd
- python314Packages.fsspec-xrootd.dist
- python314Packages.gfal2-python
- python314Packages.gfal2-python.dist
- python314Packages.gfal2-util
- python314Packages.gfal2-util.dist
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- python314Packages.xrootd
- python314Packages.xrootd.dist
- root
- root.debug
- rucio
- rucio.dist
- thepeg
- voms
- voms.bin
- voms.dev
- voms.etc
- voms.man
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---

Error logs: `x86_64-linux`

ns-3
<pre>[ 98%] Building CXX object src/dsr/CMakeFiles/dsr.dir/helper/dsr-main-helper.cc.o
[ 98%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-errorbuff.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-maintain-buff.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-gratuitous-reply-table.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-network-queue.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-option-header.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-options.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-passive-buff.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-rcache.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-routing.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-rsendbuff.cc.o
[ 99%] Building CXX object src/dsr/CMakeFiles/dsr.dir/model/dsr-rreq-table.cc.o
[ 99%] Linking CXX shared library ../../lib/libns3.44-aodv.so
cc1plus: all warnings being treated as errors
make[2]: *** [src/lte/CMakeFiles/lte.dir/build.make:1689: src/lte/CMakeFiles/lte.dir/model/lte-ue-rrc.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:3786: src/lte/CMakeFiles/lte.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 99%] Linking CXX shared library ../../lib/libns3.44-dsdv.so
[ 99%] Linking CXX shared library ../../lib/libns3.44-dsr.so
make: *** [Makefile:136: all] Error 2</pre>
