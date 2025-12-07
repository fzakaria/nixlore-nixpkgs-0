From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: 5.8.4 -> 5.9.1
Date: Sun, 07 Dec 2025 23:30:54 +0000
Message-ID: <468783.c3623771431@nixpkgs.nixlore.dev>
In-Reply-To: <468783@nixpkgs.nixlore.dev>
References: <468783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468783#issuecomment-3623771431
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468783`
Commit: `323f1945040c1a75900e16cbe529ba32902cf6ef`

---
### `x86_64-linux`

  :white_check_mark: 44 packages built:

- apfelgrid
- applgrid
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- hepmc3
- herwig
- ns-3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.root
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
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
- root
- root.debug
- thepeg
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- apfelgrid
- applgrid
- xfitter

  :white_check_mark: 39 packages built:

- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- hepmc3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- python312Packages.root
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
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
- root
- root.debug
- thepeg
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---

Error logs: `aarch64-linux`

applgrid
<pre>config.status: creating bin/Makefile
config.status: creating bin/applgrid-config
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating amconfig.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
build flags: SHELL=/nix/store/6cankpvayjgidrbx5sj1gms2s13nvfvh-bash-5.3p3/bin/bash
make  all-recursive
make[1]: Entering directory &#x27;/build/applgrid-1.6.27&#x27;
Making all in src
make[2]: Entering directory &#x27;/build/applgrid-1.6.27/src&#x27;
g++ -DHAVE_CONFIG_H -I. -I..     -O3 -DDATADIR=\&quot;/nix/store/yf560rm996mdlwlrrl8dxz8v7xp7dpxk-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -fsigned-char -fsized-deallocation -I/nix/store/78km4wvqdw23zqn1771wwbscdgjm847w-root-6.38.00/include  -I/nix/store/9zrmhdvxhyv10qy3j29r7fsiymvk44x1-hoppet-1.2.0/include -fPIC  -I/opt/local/include -g -O2  -m64  -c -o applgrid_combine-combine.o `test -f &#x27;combine.cxx&#x27; || echo &#x27;./&#x27;`combine.cxx
g++: error: unrecognized command-line option &#x27;-m64&#x27;
make[2]: *** [Makefile:686: applgrid_combine-combine.o] Error 1
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>
