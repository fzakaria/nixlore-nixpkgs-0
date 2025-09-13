From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tbb_2022: 2022.1.0 -> 2022.2.0, clean up, fix macOS; tbb_2021: drop
Date: Sat, 13 Sep 2025 18:58:43 +0000
Message-ID: <442554.c3288736066@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554#issuecomment-3288736066
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442554`
Commit: `6f72a5cd17426df4bd58de2e87c622c86cb0d9f5`

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- merkaartor
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 58 packages failed to build:

- apfelgrid
- applgrid
- darwin.linux-builder
- darwin.linux-builder-x86_64
- haskellPackages.cabal2nix-unstable
- ikos
- libnixxml
- mapserver
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- nixpkgs-manual
- nixtract
- octavePackages.mapping
- osrm-backend
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- salmon
- sbomnix
- sbomnix.dist
- scipopt-scip
- scipopt-ug
- xfitter

  :white_check_mark: 356 packages built:

- ants
- appvm
- attic-client
- bower2nix
- bundix
- cabal2nix
- cabinpkg
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- cctag
- cctag.dev
- colmena
- comma
- common-updater-scripts
- crate2nix
- crush
- devenv
- dub-to-nix
- dydisnix
- elmerfem
- f3d
- froide-govplan
- froide-govplan.dist
- gcalcli
- gcalcli.dist
- gclient2nix
- gdal (python313Packages.gdal)
- gdcm
- gmt
- grass
- haskellPackages.cachix
- haskellPackages.cachix.bin
- haskellPackages.cachix.doc
- haskellPackages.cli-nix
- haskellPackages.cli-nix.doc
- haskellPackages.hercules-ci-agent
- haskellPackages.hercules-ci-agent.doc
- haskellPackages.hercules-ci-cli
- haskellPackages.hercules-ci-cli.doc
- haskellPackages.hercules-ci-cnix-expr
- haskellPackages.hercules-ci-cnix-expr.doc
- haskellPackages.hercules-ci-cnix-store
- haskellPackages.hercules-ci-cnix-store.doc
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- haskellPackages.niv
- haskellPackages.niv.bin
- haskellPackages.niv.data
- haskellPackages.niv.doc
- haskellPackages.nix-paths
- haskellPackages.nix-paths.doc
- nix-serve-ng (haskellPackages.nix-serve-ng)
- nix-serve-ng.doc (haskellPackages.nix-serve-ng.doc)
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hci.doc
- hepmc3
- hercules-ci-agent
- home-manager
- itk (itk_5)
- itk_5_2
- kaminpar
- kcl
- libblake3
- libblake3.dev
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- luarocks-packages-updater
- luarocks-packages-updater.dist
- lux-cli
- manifold
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mdwatch
- mold
- mold-wrapped
- naja
- naja.dev
- naja.lib
- nil
- nim_lk
- niv (niv.bin, niv.data)
- nix (nixVersions.nix_2_28, nixVersions.stable)
- nix-bundle
- nix-direnv
- nix-du
- nix-eval-jobs
- nix-eval-jobs.dev
- nix-fast-build
- nix-fast-build.dist
- nix-forecast
- nix-heuristic-gc
- nix-heuristic-gc.dist
- nix-index
- nix-init
- nix-inspect
- nix-pin
- nix-plugins
- nix-prefetch
- nix-prefetch-docker
- nix-prefetch-github (python313Packages.nix-prefetch-github)
- nix-prefetch-github.dist (python313Packages.nix-prefetch-github.dist)
- nix-prefetch-github.man (python313Packages.nix-prefetch-github.man)
- nix-required-mounts
- nix-required-mounts.dist
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.dev (nixVersions.nix_2_28.dev, nixVersions.stable.dev)
- nix.doc (nixVersions.nix_2_28.doc, nixVersions.stable.doc)
- nix.man (nixVersions.nix_2_28.man, nixVersions.stable.man)
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest (nixVersions.nix_2_31)
- nixVersions.latest.dev (nixVersions.nix_2_31.dev)
- nixVersions.latest.doc (nixVersions.nix_2_31.doc)
- nixVersions.latest.man (nixVersions.nix_2_31.man)
- nixVersions.nix_2_29
- nixVersions.nix_2_29.dev
- nixVersions.nix_2_29.doc
- nixVersions.nix_2_29.man
- nixVersions.nix_2_30
- nixVersions.nix_2_30.dev
- nixVersions.nix_2_30.doc
- nixVersions.nix_2_30.man
- nixci
- nixd
- nixos-anywhere
- nixos-generators
- nixos-option
- nixos-rebuild
- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- nixos-shell
- nixpkgs-hammering
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixt
- nixt.dev
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- octavePackages.dicom
- omnix
- openorienteering-mapper
- openscad-unstable
- papilo
- paraview
- pcl
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.f3d
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.gdal
- python312Packages.gdcm
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.gstools
- python312Packages.gstools.dist
- python312Packages.hepmc3
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.nix-prefetch-github
- python312Packages.nix-prefetch-github.dist
- python312Packages.nix-prefetch-github.man
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.pyvista
- python312Packages.pyvista.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-stac
- python312Packages.rio-stac.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python312Packages.rivet
- python312Packages.root
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.tiledb
- python312Packages.tiledb.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.f3d
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.gdcm
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.hepmc3
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.nixpkgs-updaters-library
- python313Packages.nixpkgs-updaters-library.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist
- rivet (python313Packages.rivet)
- python313Packages.root
- python313Packages.tiledb
- python313Packages.tiledb.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- ragenix
- root
- saga
- scipopt-papilo
- survex
- sus-compiler
- swiftpm2nix (swiftPackages.swiftpm2nix)
- tbb_2022
- tbb_2022.dev
- terranix
- tests.haskell.cabalSdist.hercules-ci-cnix-store
- tests.haskell.cabalSdist.hercules-ci-cnix-store.doc
- tests.pkg-config.defaultPkgConfigPackages.nix-cmd
- tests.pkg-config.defaultPkgConfigPackages.nix-expr
- tests.pkg-config.defaultPkgConfigPackages.nix-main
- tests.pkg-config.defaultPkgConfigPackages.nix-store
- tests.pkgs-lib
- tiledb
- ueberzugpp
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater
- vtk (vtk_9_5)
- vtk-dicom
- vtk-full
- vtkWithQt5
- vtkWithQt6
- vulnix
- vulnix.dist
- vulnix.doc
- vulnix.man
- wp4nix
- yoda-with-root
- ytfzf
- zon2nix

---

Error logs: `aarch64-darwin`

applgrid
<pre>      |       ^
SparseMatrix3d.cxx:179:7: warning: variable &#x27;N&#x27; set but not used [-Wunused-but-set-variable]
  179 |   int N=0;
      |       ^
3 warnings generated.
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include  -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o hoppet_init.lo hoppet_init.cxx
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c hoppet_init.cxx  -fno-common -DPIC -o .libs/hoppet_init.o
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include  -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o TFileString.lo TFileString.cxx
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c TFileString.cxx  -fno-common -DPIC -o .libs/TFileString.o
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include  -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o TFileVector.lo TFileVector.cxx
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c TFileVector.cxx  -fno-common -DPIC -o .libs/TFileVector.o
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash ../libtool  --tag=CXX   --mode=compile clang++ -DHAVE_CONFIG_H -I. -I..    -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include  -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2  -m64  -c -o integral.lo integral.cxx
libtool: compile:  clang++ -DHAVE_CONFIG_H -I. -I.. -m64 -O3 -DDATADIR=\&quot;/nix/store/psn84hxm7c5m51b1dcjv5xpsqyfpgyb8-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC -I. -I.. -I. -stdlib=libc++ -pthread -std=c++17 -m64 -I/nix/store/9xzlqqisfb15vl4qs67fnin2f03ca3fm-root-6.36.04/include -I/nix/store/l4qbzlras8mk7h1gdc5d8fi0nkd6dcny-hoppet-1.2.0/include -fPIC -I/opt/local/include -g -O2 -m64 -c integral.cxx  -fno-common -DPIC -o .libs/integral.o
rootcint -f TFileStringDict.cxx -c TFileString.h -I..
/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash: line 1: rootcint: command not found
make[2]: *** [Makefile:1030: TFileStringDict.cxx] Error 127
make[2]: Leaving directory &#x27;/private/tmp/nix-build-applgrid-1.6.27.drv-0/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/private/tmp/nix-build-applgrid-1.6.27.drv-0/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

haskellPackages.cabal2nix-unstable
<pre>    test/golden-test-cases/terminal-progress-bar.nix:               OK (0.03s)

All 712 tests passed (11.66s)
Test suite regression-test: PASS
Test suite logged to: dist/test/cabal2nix-2.20.1-regression-test.log
1 of 1 test suites (1 of 1 test cases) passed.
Running phase: haddockPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;haddockPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Installing library in /nix/store/m69bivhryppnm7am0290cpqf1mv90va0-cabal2nix-unstable-2025-09-09/lib/ghc-9.8.4/lib/aarch64-osx-ghc-9.8.4/cabal2nix-2.20.1-L5m0J4RHqHbJ6qOfS1aDBc
Installing executable hackage2nix in /nix/store/m69bivhryppnm7am0290cpqf1mv90va0-cabal2nix-unstable-2025-09-09/bin
Warning: The directory
/nix/store/m69bivhryppnm7am0290cpqf1mv90va0-cabal2nix-unstable-2025-09-09/bin
is not in the system search path.
Installing executable cabal2nix in /nix/store/m69bivhryppnm7am0290cpqf1mv90va0-cabal2nix-unstable-2025-09-09/bin
Warning: The directory
/nix/store/m69bivhryppnm7am0290cpqf1mv90va0-cabal2nix-unstable-2025-09-09/bin
is not in the system search path.
Registering library for cabal2nix-2.20.1..</pre>

ikos
<pre>    ^
/tmp/nix-build-ikos-3.5.drv-0/source/ar/include/ikos/ar/semantic/statement.hpp:492:5: warning: identifier &#x27;_EndIntegerPred&#x27; is reserved because it starts with &#x27;_&#x27; followed by a capital letter [-Wreserved-identifier]
    _EndIntegerPred,
    ^
/tmp/nix-build-ikos-3.5.drv-0/source/ar/include/ikos/ar/semantic/statement.hpp:493:5: warning: identifier &#x27;_BeginFloatPred&#x27; is reserved because it starts with &#x27;_&#x27; followed by a capital letter [-Wreserved-identifier]
    _BeginFloatPred,
    ^
/tmp/nix-build-ikos-3.5.drv-0/source/ar/include/ikos/ar/semantic/statement.hpp:508:5: warning: identifier &#x27;_EndFloatPred&#x27; is reserved because it starts with &#x27;_&#x27; followed by a capital letter [-Wreserved-identifier]
    _EndFloatPred,
    ^
/tmp/nix-build-ikos-3.5.drv-0/source/ar/include/ikos/ar/semantic/statement.hpp:509:5: warning: identifier &#x27;_BeginPointerPred&#x27; is reserved because it starts with &#x27;_&#x27; followed by a capital letter [-Wreserved-identifier]
    _BeginPointerPred,
    ^
/tmp/nix-build-ikos-3.5.drv-0/source/ar/include/ikos/ar/semantic/statement.hpp:516:5: warning: identifier &#x27;_EndPointerPred&#x27; is reserved because it starts with &#x27;_&#x27; followed by a capital letter [-Wreserved-identifier]
    _EndPointerPred,
    ^
38 warnings generated.
[ 24%] Linking CXX static library libikos-ar.a
[ 24%] Built target ikos-ar
make: *** [Makefile:146: all] Error 2</pre>

libnixxml
<pre>============================================================================
# TOTAL: 6
# PASS:  1
# SKIP:  0
# XFAIL: 0
# FAIL:  5
# XPASS: 0
# ERROR: 0
============================================================================
See tests/draw/test-suite.log for debugging.
============================================================================
make[4]: *** [Makefile:990: test-suite.log] Error 1
make[4]: Leaving directory &#x27;/private/tmp/nix-build-libnixxml-unstable-2020-06-25.drv-0/source/tests/draw&#x27;
make[3]: *** [Makefile:1125: check-TESTS] Error 2
make[3]: Leaving directory &#x27;/private/tmp/nix-build-libnixxml-unstable-2020-06-25.drv-0/source/tests/draw&#x27;
make[2]: *** [Makefile:1233: check-am] Error 2
make[2]: Leaving directory &#x27;/private/tmp/nix-build-libnixxml-unstable-2020-06-25.drv-0/source/tests/draw&#x27;
make[1]: *** [Makefile:363: check-recursive] Error 1
make[1]: Leaving directory &#x27;/private/tmp/nix-build-libnixxml-unstable-2020-06-25.drv-0/source/tests&#x27;
make: *** [Makefile:397: check-recursive] Error 1</pre>

mapserver
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/4wzl0i5cqnvi4g10k8cw7wwvp7vm3xfn-mapserver-8.4.0/lib/python3.13/site-packages/mapscript/__init__.py&quot;, line 32, in &lt;module&gt;
    from .mapscript import *  # NOQA
    ^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4wzl0i5cqnvi4g10k8cw7wwvp7vm3xfn-mapserver-8.4.0/lib/python3.13/site-packages/mapscript/mapscript.py&quot;, line 10, in &lt;module&gt;
    from . import _mapscript
ImportError: dlopen(/nix/store/4wzl0i5cqnvi4g10k8cw7wwvp7vm3xfn-mapserver-8.4.0/lib/python3.13/site-packages/mapscript/_mapscript.so, 0x0002): Library not loaded: @rpath/libmapserver.2.dylib
  Referenced from: &lt;D16F0CDD-A4B7-3BD5-86CA-4B5EF6C99971&gt; /nix/store/4wzl0i5cqnvi4g10k8cw7wwvp7vm3xfn-mapserver-8.4.0/lib/python3.13/site-packages/mapscript/_mapscript.so
  Reason: tried: &#x27;/usr/local/lib/libmapserver.2.dylib&#x27; (no such file), &#x27;/usr/lib/libmapserver.2.dylib&#x27; (no such file, not in dyld cache)</pre>

nixStatic
<pre>    includedir                     : /nix/store/y2slxwyh4321jka3f9xvnmn5fynwhapd-nix-static-arm64-apple-darwin-2.28.5-dev/include
    infodir                        : /nix/store/njkq8j6wwwqq51bznycrpnilqxfdiqh7-nix-static-arm64-apple-darwin-2.28.5/share/info
    libdir                         : /nix/store/njkq8j6wwwqq51bznycrpnilqxfdiqh7-nix-static-arm64-apple-darwin-2.28.5/lib
    libexecdir                     : /nix/store/njkq8j6wwwqq51bznycrpnilqxfdiqh7-nix-static-arm64-apple-darwin-2.28.5/libexec
    localedir                      : /nix/store/njkq8j6wwwqq51bznycrpnilqxfdiqh7-nix-static-arm64-apple-darwin-2.28.5/share/locale
    libstore:localstatedir         : /nix/var
    mandir                         : /nix/store/brl0kb7nbvrj7qxc4z3q6zwjr3cwp8jy-nix-static-arm64-apple-darwin-2.28.5-man/share/man
    prefix                         : /nix/store/njkq8j6wwwqq51bznycrpnilqxfdiqh7-nix-static-arm64-apple-darwin-2.28.5
    sbindir                        : /nix/store/njkq8j6wwwqq51bznycrpnilqxfdiqh7-nix-static-arm64-apple-darwin-2.28.5/sbin
    libstore:seccomp-sandboxing    : disabled
    libstore:store-dir             : /nix/store
    libstore:sysconfdir            : /etc
    unit-tests                     : true
    wrap_mode                      : nodownload

Found ninja-1.13.1 at /nix/store/9qf4kqgd8j9psfplj573llnnvp87q2dn-ninja-1.13.1/bin/ninja

ERROR: clang does not know how to do prelinking.

A full log can be found at /private/tmp/nix-build-nix-static-arm64-apple-darwin-2.28.5.drv-0/source/build/meson-logs/meson-log.txt</pre>

nixtract
<pre>---- src/nix/narinfo.rs - nix::narinfo::NarInfo::fetch (line 51) stdout ----
Test executable failed (exit status: 101).

stderr:

thread &#x27;reqwest-internal-sync-runtime&#x27; panicked at /private/tmp/nix-build-nixtract-0.3.0.drv-0/nixtract-0.3.0-vendor/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

thread &#x27;main&#x27; panicked at /private/tmp/nix-build-nixtract-0.3.0.drv-0/nixtract-0.3.0-vendor/reqwest-0.11.27/src/blocking/client.rs:1215:5:
event loop thread panicked

failures:
    src/nix/narinfo.rs - nix::narinfo::NarInfo::fetch (line 51)

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.84s

error: doctest failed, to rerun pass `--doc`</pre>

osrm-backend
<pre>  [CMakeFiles/foo.dir/build.make:104: libfoo.a] Error 2

  make[2]: Leaving directory
  &#x27;/private/tmp/nix-build-osrm-backend-6.0.0.drv-0/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make[1]: *** [CMakeFiles/Makefile2:93: CMakeFiles/foo.dir/all] Error 2

  make[1]: Leaving directory
  &#x27;/private/tmp/nix-build-osrm-backend-6.0.0.drv-0/source/build/CMakeFiles/_CMakeLTOTest-CXX/bin&#x27;

  make: *** [Makefile:94: all] Error 2

  &gt;

-- Configuring incomplete, errors occurred!</pre>

python312Packages.folium
<pre>configfile: pyproject.toml
collecting ...
collecting 1 item
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module &#x27;/private/tmp/nix-build-python3.12-folium-0.20.0.drv-0/source/tests/snapshots/test_snapshots.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/y6hx9cmhnnypdwqy8i5knrzk9lx88mwv-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in &lt;module&gt;
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named &#x27;pixelmatch&#x27;
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.23s ========================</pre>

python312Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 9.67s ============</pre>

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /private/tmp/nix-build-python3.12-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 24 warnings
  /private/tmp/nix-build-python3.12-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /private/tmp/nix-build-python3.12-pandera-0.25.0.drv-0/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn&#x27;t have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
= 3 failed, 3885 passed, 47 skipped, 12 deselected, 47 xfailed, 7622 warnings in 193.92s (0:03:13) =</pre>

python313Packages.folium
<pre>configfile: pyproject.toml
collecting ...
collecting 1 item
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module &#x27;/private/tmp/nix-build-python3.13-folium-0.20.0.drv-0/source/tests/snapshots/test_snapshots.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in &lt;module&gt;
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named &#x27;pixelmatch&#x27;
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 1.11s ========================</pre>

python313Packages.mapclassify
<pre>FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_frameon - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_vlines[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_cmap_class[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_position[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_legendgram.py::TestLegendgram::test_legendgram_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_despine[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_mapclassify.py::TestPlots::test_histogram_plot_linewidth[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_no_classify_default[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_pass_in_ax[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_classify_xy_redblue[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_divergent_revert_alpha_min_alpha[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_userdefined_colors[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_shifted_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_truncated_colormap[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
FAILED mapclassify/tests/test_value_by_alpha.py::TestValueByAlphaChoropleth::test_legend_kwargs[png] - RuntimeError: *** -[__NSPlaceholderArray initWithObjects:count:]: attempt t...
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 6.65s ============</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /private/tmp/nix-build-python3.13-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 24 warnings
  /private/tmp/nix-build-python3.13-pandera-0.25.0.drv-0/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /private/tmp/nix-build-python3.13-pandera-0.25.0.drv-0/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn&#x27;t have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
= 3 failed, 3880 passed, 47 skipped, 17 deselected, 47 xfailed, 7622 warnings in 163.39s (0:02:43) =</pre>

salmon
<pre>/nix/store/797z3fy28rz9hd7k7jr1hysq9mhjvggb-libcxx-19.1.7-dev/include/c++/v1/__atomic/atomic.h:58:11: note: candidate function has been explicitly deleted
   58 |   atomic&amp; operator=(const atomic&amp;)          = delete;
      |           ^
/nix/store/797z3fy28rz9hd7k7jr1hysq9mhjvggb-libcxx-19.1.7-dev/include/c++/v1/__atomic/atomic.h:59:11: note: candidate function has been explicitly deleted
   59 |   atomic&amp; operator=(const atomic&amp;) volatile = delete;
      |           ^
/nix/store/797z3fy28rz9hd7k7jr1hysq9mhjvggb-libcxx-19.1.7-dev/include/c++/v1/__atomic/atomic.h:49:29: note: candidate function
   49 |   _LIBCPP_HIDE_FROM_ABI _Tp operator=(_Tp __d) volatile _NOEXCEPT {
      |                             ^
/nix/store/797z3fy28rz9hd7k7jr1hysq9mhjvggb-libcxx-19.1.7-dev/include/c++/v1/__atomic/atomic.h:53:29: note: candidate function
   53 |   _LIBCPP_HIDE_FROM_ABI _Tp operator=(_Tp __d) _NOEXCEPT {
      |                             ^
1 error generated.
make[2]: *** [external/pufferfish/external/twopaco/graphconstructor/CMakeFiles/twopaco.dir/build.make:93: external/pufferfish/external/twopaco/graphconstructor/CMakeFiles/twopaco.dir/constructor.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:357: external/pufferfish/external/twopaco/graphconstructor/CMakeFiles/twopaco.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  7%] Building CXX object external/pufferfish/external/twopaco/graphdump/CMakeFiles/graphdump.dir/__/common/streamfastaparser.cpp.o
[  8%] Linking CXX static library libgraphdump.a
[  8%] Built target graphdump
make: *** [Makefile:166: all] Error 2</pre>
