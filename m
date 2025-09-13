From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tbb_2022: 2022.1.0 -> 2022.2.0, clean up, fix macOS; tbb_2021: drop
Date: Sat, 13 Sep 2025 18:52:47 +0000
Message-ID: <442554.c3288732368@nixpkgs.nixlore.dev>
In-Reply-To: <442554@nixpkgs.nixlore.dev>
References: <442554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442554#issuecomment-3288732368
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442554`
Commit: `6f72a5cd17426df4bd58de2e87c622c86cb0d9f5`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- merkaartor
- pytrainer
- pytrainer.dist
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 48 packages failed to build:

- apfelgrid
- applgrid
- expliot
- expliot.dist
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.hy3
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprexpo
- hyprlandPlugins.hyprfocus
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtrails
- nixStatic
- nixStatic.dev
- nixStatic.doc
- nixStatic.man
- python312Packages.dipy
- python312Packages.dipy.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.dipy
- python313Packages.dipy.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- tests.devShellTools.nixos
- xfitter

  :white_check_mark: 600 packages built:

- ants
- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- appcsxcad
- appvm
- attic-client
- autotier
- bambu-studio
- bambu-studio.debug
- basalt-monado
- blender
- blendfarm
- bower2nix
- bundix
- cabal2nix
- cabinpkg
- cached-nix-shell
- cachix (cachix.bin, cachix.doc)
- cctag
- cctag.dev
- chirpstack-concentratord
- cloudcompare
- colmena
- comma
- common-updater-scripts
- crate2nix
- crush
- csxcad
- devenv
- disko
- dub-to-nix
- dydisnix
- elmerfem
- entwine
- evcxr
- exhibit
- ezminc
- f3d
- f3d.man
- freecad
- frigate
- froide (python313Packages.froide)
- froide-govplan
- froide-govplan.dist
- froide.dist (python313Packages.froide.dist)
- fusionInventory
- gcalcli
- gcalcli.dist
- gclient2nix
- gdal (python313Packages.gdal)
- gdcm
- glpi-agent
- gmt
- gplates
- grass
- grimblast
- haskellPackages.cabal2nix-unstable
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
- haskellPackages.nix-serve-ng
- haskellPackages.nix-serve-ng.doc
- haskellPackages.nix-thunk
- haskellPackages.nix-thunk.doc
- haskellPackages.nvfetcher
- haskellPackages.nvfetcher.doc
- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- hci
- hdrop
- hepmc3
- hercules-ci-agent
- home-manager
- hydra
- hydra.doc
- hyprland
- hyprland.dev
- hyprland.man
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hyprscrolling
- hyprlandPlugins.hyprwinwrap
- hyprlandPlugins.xtra-dispatchers
- hyprpanel
- hyprshade
- hyprshade.dist
- hyprshot
- ikos
- intensity-normalization (python313Packages.intensity-normalization)
- intensity-normalization.dist (python313Packages.intensity-normalization.dist)
- itk (itk_5)
- itk_5_2
- kaminpar
- kcl
- libblake3
- libblake3.dev
- libloot
- libloot.dev
- libloot.doc
- libnixxml
- limo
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
- mapserver
- mdwatch
- mirtk
- mold
- mold-wrapped
- mysql-workbench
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
- nix-serve
- nix-serve-ng
- nix-template
- nix-unit
- nix-update
- nix-update.dist
- nix-visualize
- nix-visualize.dist
- nix-web
- nix.debug (nixVersions.nix_2_28.debug, nixVersions.stable.debug)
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
- nixpkgs-manual
- nixpkgs-review
- nixpkgs-review.dist
- nixpkgs-reviewFull
- nixpkgs-reviewFull.dist
- nixseparatedebuginfod2
- nixt
- nixt.dev
- nixtract
- node2nix (nodePackages.node2nix)
- nodePackages_latest.node2nix
- nps
- nuget-to-json
- nurl
- nvfetcher
- nwg-panel
- nwg-panel.dist
- octavePackages.dicom
- octavePackages.mapping
- omnix
- openems
- openorienteering-mapper
- openscad-unstable
- openvino
- openvino.python
- orca-slicer
- orca-slicer.debug
- osmscout-server
- osrm-backend
- otb
- papilo
- paraview
- pcl
- pdal
- pdf4qt
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perlPackages.Tirex (perl540Packages.Tirex)
- perlPackages.Tirex.devdoc (perl540Packages.Tirex.devdoc)
- prusa-slicer
- prusa-slicer.debug
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.dcmstack
- python312Packages.dcmstack.dist
- python312Packages.deid
- python312Packages.deid.dist
- python312Packages.dicom-numpy
- python312Packages.dicom-numpy.dist
- python312Packages.dicom2nifti
- python312Packages.dicom2nifti.dist
- python312Packages.dicomweb-client
- python312Packages.dicomweb-client.dist
- python312Packages.django-bootstrap4
- python312Packages.django-bootstrap4.dist
- python312Packages.django-bootstrap5
- python312Packages.django-bootstrap5.dist
- python312Packages.drf-extra-fields
- python312Packages.drf-extra-fields.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.fast-simplification
- python312Packages.fast-simplification.dist
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.fslpy
- python312Packages.fslpy.dist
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
- python312Packages.heudiconv
- python312Packages.heudiconv.dist
- python312Packages.highdicom
- python312Packages.highdicom.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.intensity-normalization
- python312Packages.intensity-normalization.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.manifold3d
- python312Packages.manifold3d.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.mayavi
- python312Packages.mayavi.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.nibabel
- python312Packages.nibabel.dist
- python312Packages.nilearn
- python312Packages.nilearn.dist
- python312Packages.nipy
- python312Packages.nipy.dist
- python312Packages.nipype
- python312Packages.nipype.dist
- python312Packages.nitime
- python312Packages.nitime.dist
- python312Packages.nitransforms
- python312Packages.nitransforms.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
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
- python312Packages.openvino
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pybids
- python312Packages.pybids.dist
- python312Packages.pydicom
- python312Packages.pydicom.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pylibjpeg
- python312Packages.pylibjpeg-openjpeg
- python312Packages.pylibjpeg-openjpeg.dist
- python312Packages.pylibjpeg-rle
- python312Packages.pylibjpeg-rle.dist
- python312Packages.pylibjpeg.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pynetdicom
- python312Packages.pynetdicom.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyorthanc
- python312Packages.pyorthanc.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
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
- python312Packages.scipp
- python312Packages.scipp.dist
- python312Packages.sfepy
- python312Packages.sfepy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.templateflow
- python312Packages.templateflow.dist
- python312Packages.tiledb
- python312Packages.tiledb.dist
- python312Packages.trx-python
- python312Packages.trx-python.dist
- python312Packages.vtk
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python312Packages.xnatpy
- python312Packages.xnatpy.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cartopy
- python313Packages.cartopy.dist
- python313Packages.dcmstack
- python313Packages.dcmstack.dist
- python313Packages.deid
- python313Packages.deid.dist
- python313Packages.dicom-numpy
- python313Packages.dicom-numpy.dist
- python313Packages.dicom2nifti
- python313Packages.dicom2nifti.dist
- python313Packages.dicomweb-client
- python313Packages.dicomweb-client.dist
- python313Packages.django-bootstrap4
- python313Packages.django-bootstrap4.dist
- python313Packages.django-bootstrap5
- python313Packages.django-bootstrap5.dist
- python313Packages.drf-extra-fields
- python313Packages.drf-extra-fields.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.fslpy
- python313Packages.fslpy.dist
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
- python313Packages.heudiconv
- python313Packages.heudiconv.dist
- python313Packages.highdicom
- python313Packages.highdicom.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.nibabel
- python313Packages.nibabel.dist
- python313Packages.nilearn
- python313Packages.nilearn.dist
- python313Packages.nipy
- python313Packages.nipy.dist
- python313Packages.nipype
- python313Packages.nipype.dist
- python313Packages.nitime
- python313Packages.nitime.dist
- python313Packages.nitransforms
- python313Packages.nitransforms.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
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
- python313Packages.openvino
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pybids
- python313Packages.pybids.dist
- python313Packages.pydicom
- python313Packages.pydicom.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pylibjpeg
- python313Packages.pylibjpeg-openjpeg
- python313Packages.pylibjpeg-openjpeg.dist
- python313Packages.pylibjpeg-rle
- python313Packages.pylibjpeg-rle.dist
- python313Packages.pylibjpeg.dist
- python313Packages.pynetdicom
- python313Packages.pynetdicom.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyorthanc
- python313Packages.pyorthanc.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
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
- python313Packages.scipp
- python313Packages.scipp.dist
- python313Packages.templateflow
- python313Packages.templateflow.dist
- python313Packages.tiledb
- python313Packages.tiledb.dist
- python313Packages.trx-python
- python313Packages.trx-python.dist
- python313Packages.vtk
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python313Packages.xnatpy
- python313Packages.xnatpy.dist
- qcsxcad
- qcsxcad.dev
- qgis
- qgis-ltr
- qmapshack
- ragenix
- root
- root.debug
- rtabmap
- saga
- salmon
- sbomnix
- sbomnix.dist
- scipopt-gcg
- scipopt-papilo
- scipopt-scip
- scipopt-ug
- sumo
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)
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
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- thepeg
- therion
- tiledb
- tunnelx
- ueberzugpp
- universal-android-debloater
- update-nix-fetchgit
- update-python-libraries
- valhalla
- vimPluginsUpdater
- vpv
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
- xdg-desktop-portal-hyprland
- xosd-xft
- yoda-with-root
- ytfzf
- zon2nix

---

Error logs: `aarch64-linux`

applgrid
<pre>config.status: creating bin/applgrid-config
config.status: creating Makefile
config.status: creating src/Makefile
config.status: creating amconfig.h
config.status: executing depfiles commands
config.status: executing libtool commands
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
make  all-recursive
make[1]: Entering directory &#x27;/build/applgrid-1.6.27&#x27;
Making all in src
make[2]: Entering directory &#x27;/build/applgrid-1.6.27/src&#x27;
g++ -DHAVE_CONFIG_H -I. -I..     -O3 -DDATADIR=\&quot;/nix/store/wqrzhy6gwjfvljmp9sjp2cq2xdvawvqv-applgrid-1.6.27/share/applgrid\&quot; -Wall -Wextra -fPIC  -I. -I.. -I.  -pthread -std=c++17 -fsigned-char -I/nix/store/f3n34xm5ili32a5v76fk5zpj18v1i7gz-root-6.36.04/include  -I/nix/store/cgcclsx2isbzqc9pzcha28xpgnln8h3k-hoppet-1.2.0/include -fPIC  -I/opt/local/include -g -O2  -m64  -c -o applgrid_combine-combine.o `test -f &#x27;combine.cxx&#x27; || echo &#x27;./&#x27;`combine.cxx
g++: error: unrecognized command-line option &#x27;-m64&#x27;
make[2]: *** [Makefile:686: applgrid_combine-combine.o] Error 1
make[2]: Leaving directory &#x27;/build/applgrid-1.6.27/src&#x27;
make[1]: *** [Makefile:482: all-recursive] Error 1
make[1]: Leaving directory &#x27;/build/applgrid-1.6.27&#x27;
make: *** [Makefile:372: all] Error 2</pre>

hyprlandPlugins.borders-plus-plus
<pre>      |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  141 |                                     **PNATURALROUND ? ORIGINALROUND : -1);
      |                                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/borders-plus-plus/borderDeco.cpp:140:36: note: there are 2 candidates
In file included from /nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/render/Renderer.hpp:7,
                 from /build/borders-plus-plus/borderDeco.cpp:5:
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:222:18: note: candidate 1: &#x27;void CHyprOpenGLImpl::renderBorder(const Hyprutils::Math::CBox&amp;, const CGradientValueData&amp;, SBorderRenderData)&#x27;
  222 |     void         renderBorder(const CBox&amp;, const CGradientValueData&amp;, SBorderRenderData data);
      |                  ^~~~~~~~~~~~
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:222:18: note: candidate expects 3 arguments, 7 provided
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:223:18: note: candidate 2: &#x27;void CHyprOpenGLImpl::renderBorder(const Hyprutils::Math::CBox&amp;, const CGradientValueData&amp;, const CGradientValueData&amp;, float, SBorderRenderData)&#x27;
  223 |     void         renderBorder(const CBox&amp;, const CGradientValueData&amp;, const CGradientValueData&amp;, float lerp, SBorderRenderData data);
      |                  ^~~~~~~~~~~~
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/render/OpenGL.hpp:223:18: note: candidate expects 5 arguments, 7 provided
[ 60%] Building CXX object CMakeFiles/borders-plus-plus.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
[ 80%] Building CXX object CMakeFiles/borders-plus-plus.dir/main.cpp.o
make[2]: *** [CMakeFiles/borders-plus-plus.dir/build.make:93: CMakeFiles/borders-plus-plus.dir/borderDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/borders-plus-plus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hy3
<pre>/build/source/src/Hy3Node.cpp: In member function &#x27;bool Hy3Node::isUrgent()&#x27;:
/build/source/src/Hy3Node.cpp:636:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
  636 | }
      | ^
/build/source/src/Hy3Node.cpp: In member function &#x27;void Hy3Node::recalcSizePosRecursive(bool)&#x27;:
/build/source/src/Hy3Node.cpp:396:16: warning: &#x27;constraint&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  396 |         double ratio_mul =
      |                ^~~~~~~~~
/build/source/src/Hy3Node.cpp:378:16: note: &#x27;constraint&#x27; was declared here
  378 |         double constraint;
      |                ^~~~~~~~~~
[ 55%] Building CXX object CMakeFiles/hy3.dir/src/TabGroup.cpp.o
/build/source/src/TabGroup.cpp:13:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   13 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hy3.dir/build.make:135: CMakeFiles/hy3.dir/src/TabGroup.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hy3.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hypr-dynamic-cursors
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fpwvrh9z69nal4l7xz41iqjbwvx2qmrm-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
g++ -Wall --no-gnu-unique -fPIC -std=c++26 -g -I/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src -I/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include -I/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/protocols -I/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland -I/nix/store/rzadpc8cclc3mi2yjrijrr327a85saic-pixman-0.46.2/include/pixman-1 -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include -I/nix/store/vikbv4blzfwkbmcy9l07541fijsqz6z7-libdrm-2.4.125-dev/include/libdrm -c src/cursor.cpp -o out/cursor.o
src/cursor.cpp: In member function &#x27;SP&lt;Aquamarine::IBuffer&gt; CDynamicCursors::renderHardware(CPointerManager*, SP&lt;CPointerManager::SMonitorPointerState&gt;, SP&lt;CTexture&gt;)&#x27;:
src/cursor.cpp:226:116: error: &#x27;class CCompositor&#x27; has no member named &#x27;m_drmFD&#x27;; did you mean &#x27;m_drm&#x27;?
  226 |         options.multigpu = state-&gt;monitor-&gt;m_output-&gt;getBackend()-&gt;preferredAllocator()-&gt;drmFD() != g_pCompositor-&gt;m_drmFD;
      |                                                                                                                    ^~~~~~~
      |                                                                                                                    m_drm
make: *** [Makefile:21: out/cursor.o] Error 1</pre>

hyprlandPlugins.hyprbars
<pre>    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /build/hyprbars/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j2 SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
[ 40%] Building CXX object CMakeFiles/hyprbars.dir/BarPassElement.cpp.o
[ 40%] Building CXX object CMakeFiles/hyprbars.dir/barDeco.cpp.o
/build/hyprbars/barDeco.cpp:11:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   11 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprbars.dir/build.make:93: CMakeFiles/hyprbars.dir/barDeco.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprbars.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprexpo
<pre>[ 40%] Building CXX object CMakeFiles/hyprexpo.dir/OverviewPassElement.cpp.o
[ 60%] Building CXX object CMakeFiles/hyprexpo.dir/main.cpp.o
/build/hyprexpo/main.cpp: In function &#x27;PLUGIN_DESCRIPTION_INFO pluginInit(void*)&#x27;:
/build/hyprexpo/main.cpp:222:31: warning: &#x27;bool HyprlandAPI::addDispatcher(void*, const std::string&amp;, std::function&lt;void(std::__cxx11::basic_string&lt;char&gt;)&gt;)&#x27; is deprecated [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
  222 |     HyprlandAPI::addDispatcher(PHANDLE, &quot;hyprexpo:expo&quot;, onExpoDispatcher);
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/hyprexpo/globals.hpp:3,
                 from /build/hyprexpo/main.cpp:11:
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/plugins/PluginAPI.hpp:249:33: note: declared here
  249 |     APICALL [[deprecated]] bool addDispatcher(HANDLE handle, const std::string&amp; name, std::function&lt;void(std::string)&gt; handler);
      |                                 ^~~~~~~~~~~~~
[ 80%] Building CXX object CMakeFiles/hyprexpo.dir/overview.cpp.o
/build/hyprexpo/overview.cpp:8:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    8 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprexpo.dir/build.make:121: CMakeFiles/hyprexpo.dir/overview.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprexpo.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprfocus
<pre>    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

-- Build files have been written to: /build/hyprfocus/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j2 SHELL=/nix/store/hxmi7d6vbdgbzklm4icfk2y83ncw8la9-bash-5.3p3/bin/bash
[ 33%] Building CXX object CMakeFiles/hyprfocus.dir/main.cpp.o
[ 66%] Building CXX object CMakeFiles/hyprfocus.dir/CMakeFiles/3.31.7/CompilerIdCXX/CMakeCXXCompilerId.cpp.o
/build/hyprfocus/main.cpp:14:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
   14 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/hyprfocus.dir/build.make:93: CMakeFiles/hyprfocus.dir/main.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprfocus.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

hyprlandPlugins.hyprgrass
<pre>      |                                  ^~~~~~~~~~~~~~~~~
../src/GestureManager.cpp:364:34: error: &#x27;class CInputManager&#x27; has no member named &#x27;endWorkspaceSwipe&#x27;
  364 |                 g_pInputManager-&gt;endWorkspaceSwipe();
      |                                  ^~~~~~~~~~~~~~~~~
../src/GestureManager.cpp: In member function &#x27;bool GestureManager::handleWorkspaceSwipe(GestureDirection)&#x27;:
../src/GestureManager.cpp:383:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;beginWorkspaceSwipe&#x27;
  383 |         g_pInputManager-&gt;beginWorkspaceSwipe();
      |                          ^~~~~~~~~~~~~~~~~~~
../src/GestureManager.cpp: In member function &#x27;void GestureManager::updateWorkspaceSwipe()&#x27;:
../src/GestureManager.cpp:392:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;m_activeSwipe&#x27;
  392 |         g_pInputManager-&gt;m_activeSwipe.pWorkspaceBegin-&gt;m_renderOffset-&gt;getConfig()-&gt;pValues-&gt;internalStyle ==
      |                          ^~~~~~~~~~~~~
../src/GestureManager.cpp:394:26: error: &#x27;class CInputManager&#x27; has no member named &#x27;m_activeSwipe&#x27;
  394 |         g_pInputManager-&gt;m_activeSwipe.pWorkspaceBegin-&gt;m_renderOffset-&gt;getConfig()
      |                          ^~~~~~~~~~~~~
../src/GestureManager.cpp:407:22: error: &#x27;class CInputManager&#x27; has no member named &#x27;updateWorkspaceSwipe&#x27;
  407 |     g_pInputManager-&gt;updateWorkspaceSwipe(VERTANIMS ? -swipe_delta.y : -swipe_delta.x);
      |                      ^~~~~~~~~~~~~~~~~~~~
[11/14] Compiling C++ object src/libhyprgrass.so.p/VecSet.cpp.o
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprspace
<pre>src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Overview.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/Render.cpp:2:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.cpp:5:
src/Globals.hpp:9:10: fatal error: hyprland/src/managers/AnimationManager.hpp: No such file or directory
    9 | #include &lt;hyprland/src/managers/AnimationManager.hpp&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:7: all] Error 1</pre>

hyprlandPlugins.hyprsplit
<pre>../src/main.cpp:460:23: note: there are 3 candidates
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:13: note: candidate 1: &#x27;bool valid(const PHLWORKSPACE&amp;)&#x27;
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |             ^~~~~
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/desktop/Workspace.hpp:106:39: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;const PHLWORKSPACE&amp;&#x27; {aka &#x27;const Hyprutils::Memory::CSharedPointer&lt;CWorkspace&gt;&amp;&#x27;}
  106 | inline bool valid(const PHLWORKSPACE&amp; ref) {
      |                   ~~~~~~~~~~~~~~~~~~~~^~~
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:13: note: candidate 2: &#x27;bool valid(PHLWINDOW)&#x27;
  455 | inline bool valid(PHLWINDOW w) {
      |             ^~~~~
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:455:29: note: no known conversion for argument 1 from &#x27;const Hyprutils::Memory::CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;PHLWINDOW&#x27; {aka &#x27;Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;&#x27;}
  455 | inline bool valid(PHLWINDOW w) {
      |                   ~~~~~~~~~~^
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:13: note: candidate 3: &#x27;bool valid(PHLWINDOWREF)&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |             ^~~~~
/nix/store/m5hrzy30kx3x5x8fh98bxrv3q54izw17-hyprland-0.51.0-dev/include/hyprland/src/desktop/Window.hpp:459:32: note: no known conversion for argument 1 from &#x27;CWeakPointer&lt;CWorkspace&gt;&#x27; to &#x27;CWeakPointer&lt;CWindow&gt;&#x27;
  459 | inline bool valid(PHLWINDOWREF w) {
      |                   ~~~~~~~~~~~~~^
ninja: build stopped: subcommand failed.</pre>

hyprlandPlugins.hyprtrails
<pre>      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:248:83: warning: narrowing conversion of &#x27;((PWINDOW.Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;::operator-&gt;()-&gt;CWindow::m_realPosition.Hyprutils::Memory::CSharedPointer&lt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt; &gt;::operator-&gt;()-&gt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt;::value().Hyprutils::Math::Vector2D::y + PWINDOW.Hyprutils::Memory::CSharedPointer&lt;CWindow&gt;::operator-&gt;()-&gt;CWindow::m_realSize.Hyprutils::Memory::CSharedPointer&lt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt; &gt;::operator-&gt;()-&gt;Hyprutils::Animation::CGenericAnimatedVariable&lt;Hyprutils::Math::Vector2D, SAnimationContext&gt;::value().Hyprutils::Math::Vector2D::y) / pMonitor.Hyprutils::Memory::CSharedPointer&lt;CMonitor&gt;::operator-&gt;()-&gt;CMonitor::m_size.Hyprutils::Math::Vector2D::y)&#x27; from &#x27;double&#x27; to &#x27;float&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  248 |             (PWINDOW-&gt;m_realPosition-&gt;value().y + PWINDOW-&gt;m_realSize-&gt;value().y) / pMonitor-&gt;m_size.y};
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp: In member function &#x27;virtual void CTrail::damageEntire()&#x27;:
/build/hyprtrails/trail.cpp:335:16: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::x - ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  335 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:335:66: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowPos.Hyprutils::Math::Vector2D::y - ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  335 |     CBox dm = {(int)(m_lastWindowPos.x - m_seExtents.topLeft.x), (int)(m_lastWindowPos.y - m_seExtents.topLeft.y),
      |                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:336:16: warning: narrowing conversion of &#x27;(int)(((CTrail*)this)-&gt;CTrail::m_lastWindowSize.Hyprutils::Math::Vector2D::x + ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::x + ((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::bottomRight.Hyprutils::Math::Vector2D::x)&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  336 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/hyprtrails/trail.cpp:336:95: warning: narrowing conversion of &#x27;(int)((CTrail*)this)-&gt;CTrail::m_seExtents.Hyprutils::Math::SBoxExtents::topLeft.Hyprutils::Math::Vector2D::y&#x27; from &#x27;int&#x27; to &#x27;double&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wnarrowing-Wnarrowing8;;]
  336 |                (int)(m_lastWindowSize.x + m_seExtents.topLeft.x + m_seExtents.bottomRight.x), (int)m_seExtents.topLeft.y};
      |                                                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/hyprtrails.dir/build.make:121: CMakeFiles/hyprtrails.dir/trail.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/hyprtrails.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

python312Packages.dipy
<pre>[44/123] Compiling C object dipy/utils/omp.cpython-312-aarch64-linux-gnu.so.p/meson-generated_omp.c.o
[45/123] Generating &#x27;dipy/align/crosscorr.cpython-312-aarch64-linux-gnu.so.p/crosscorr.c&#x27;
[46/123] Generating &#x27;dipy/align/vector_fields.cpython-312-aarch64-linux-gnu.so.p/vector_fields.c&#x27;
[47/123] Compiling C object dipy/denoise/shift_twist_convolution.cpython-312-aarch64-linux-gnu.so.p/meson-generated_shift_twist_convolution.c.o
dipy/denoise/shift_twist_convolution.cpython-312-aarch64-linux-gnu.so.p/shift_twist_convolution.c: In function ‘__pyx_f_4dipy_7denoise_23shift_twist_convolution_perform_convolution._omp_fn.0’:
dipy/denoise/shift_twist_convolution.cpython-312-aarch64-linux-gnu.so.p/shift_twist_convolution.c:20657:138: warning: ‘__pyx_clineno’ may be used uninitialized [-Wmaybe-uninitialized]
20657 |                                   __pyx_parallel_filename = __pyx_filename; __pyx_parallel_lineno = __pyx_lineno; __pyx_parallel_clineno = __pyx_clineno;
      |                                                                                                                   ~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
dipy/denoise/shift_twist_convolution.cpython-312-aarch64-linux-gnu.so.p/shift_twist_convolution.c:19921:7: note: ‘__pyx_clineno’ was declared here
19921 |   int __pyx_clineno = 0;
      |       ^~~~~~~~~~~~~

[48/123] Compiling C object dipy/align/bundlemin.cpython-312-aarch64-linux-gnu.so.p/meson-generated_bundlemin.c.o
[49/123] Compiling C object dipy/segment/clustering_algorithms.cpython-312-aarch64-linux-gnu.so.p/meson-generated_clustering_algorithms.c.o
[50/123] Compiling C object dipy/denoise/denspeed.cpython-312-aarch64-linux-gnu.so.p/meson-generated_denspeed.c.o
[51/123] Compiling C object dipy/direction/pmf.cpython-312-aarch64-linux-gnu.so.p/meson-generated_pmf.c.o
[52/123] Compiling C object dipy/denoise/pca_noise_estimate.cpython-312-aarch64-linux-gnu.so.p/meson-generated_pca_noise_estimate.c.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python312Packages.folium
<pre>collecting ...
collecting 1 item
collecting 63 items / 1 error
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module &#x27;/build/source/tests/snapshots/test_snapshots.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/fnxv8pc5hsxx9qm8xb9w25i1r3cvsxw9-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in &lt;module&gt;
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named &#x27;pixelmatch&#x27;
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 2.31s ========================</pre>

python312Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn&#x27;t have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
= 3 failed, 3928 passed, 47 skipped, 5 deselected, 47 xfailed, 7643 warnings in 332.32s (0:05:32) =</pre>

python313Packages.dipy
<pre>[29/123] Generating &#x27;dipy/segment/clusteringspeed.cpython-313-aarch64-linux-gnu.so.p/clusteringspeed.c&#x27;
[30/123] Generating &#x27;dipy/align/transforms.cpython-313-aarch64-linux-gnu.so.p/transforms.c&#x27;
[31/123] Generating &#x27;dipy/utils/tests/test_fast_numpy.cpython-313-aarch64-linux-gnu.so.p/test_fast_numpy.c&#x27;
[32/123] Generating &#x27;dipy/align/parzenhist.cpython-313-aarch64-linux-gnu.so.p/parzenhist.c&#x27;
[33/123] Generating &#x27;dipy/align/expectmax.cpython-313-aarch64-linux-gnu.so.p/expectmax.c&#x27;
[34/123] Generating &#x27;dipy/direction/bootstrap_direction_getter.cpython-313-aarch64-linux-gnu.so.p/bootstrap_direction_getter.c&#x27;
[35/123] Generating &#x27;dipy/tracking/propspeed.cpython-313-aarch64-linux-gnu.so.p/propspeed.c&#x27;
[36/123] Generating &#x27;dipy/tracking/vox2track.cpython-313-aarch64-linux-gnu.so.p/vox2track.c&#x27;
[37/123] Generating &#x27;dipy/direction/probabilistic_direction_getter.cpython-313-aarch64-linux-gnu.so.p/probabilistic_direction_getter.c&#x27;
[38/123] Generating &#x27;dipy/direction/ptt_direction_getter.cpython-313-aarch64-linux-gnu.so.p/ptt_direction_getter.c&#x27;
[39/123] Generating &#x27;dipy/align/sumsqdiff.cpython-313-aarch64-linux-gnu.so.p/sumsqdiff.c&#x27;
[40/123] Generating &#x27;dipy/segment/featurespeed.cpython-313-aarch64-linux-gnu.so.p/featurespeed.c&#x27;
[41/123] Generating &#x27;dipy/tracking/streamlinespeed.cpython-313-aarch64-linux-gnu.so.p/streamlinespeed.c&#x27;
[42/123] Generating &#x27;dipy/tracking/stopping_criterion.cpython-313-aarch64-linux-gnu.so.p/stopping_criterion.c&#x27;
[43/123] Generating &#x27;dipy/core/interpolation.cpython-313-aarch64-linux-gnu.so.p/interpolation.c&#x27;
[44/123] Generating &#x27;dipy/align/crosscorr.cpython-313-aarch64-linux-gnu.so.p/crosscorr.c&#x27;
[45/123] Generating &#x27;dipy/align/vector_fields.cpython-313-aarch64-linux-gnu.so.p/vector_fields.c&#x27;
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.folium
<pre>collecting ...
collecting 1 item
collecting 83 items / 1 error
collected 218 items / 1 error / 10 deselected / 208 selected

==================================== ERRORS ====================================
______________ ERROR collecting tests/snapshots/test_snapshots.py ______________
ImportError while importing test module &#x27;/build/source/tests/snapshots/test_snapshots.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/snapshots/test_snapshots.py:8: in &lt;module&gt;
    from pixelmatch.contrib.PIL import pixelmatch
E   ModuleNotFoundError: No module named &#x27;pixelmatch&#x27;
=========================== short test summary info ============================
ERROR tests/snapshots/test_snapshots.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 10 deselected, 1 error in 2.67s ========================</pre>

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /build/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 24 warnings
  /build/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:1021: UserWarning: Dataframe check doesn&#x27;t have a defined strategy. Falling back to filtering drawn values based on the check definition. This can considerably slow down data-generation.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: &#x27;GeoDataFrame&#x27; object layout differs from &#x27;DataFrame&#x27;
= 3 failed, 3923 passed, 47 skipped, 10 deselected, 47 xfailed, 7643 warnings in 329.35s (0:05:29) =</pre>

tests.devShellTools.nixos
<pre>docker # Creating layer 70 from paths: [&#x27;/nix/store/fp4bszjavnlf2v14j5asdyv2b8igc5cf-stdenv-linux&#x27;]
docker # Creating layer 71 with customisation...
docker # Adding manifests...
docker # Done.
docker # [  267.552756] dockerd[856]: time=&quot;2025-09-13T18:02:03.681065440Z&quot; level=info msg=&quot;Layer sha256:95f926e32b13c648999929c03f5def07f42002c07b32aa8665b80268eb5a96e2 cleaned up&quot;
docker # [  267.564548] dockerd[856]: time=&quot;2025-09-13T18:02:03.693174720Z&quot; level=info msg=&quot;Layer sha256:0c576ada2942a9cfdd12c02ea4b6ebab52ebe865b0efa679cf6ec1cb85ed50e1 cleaned up&quot;
docker # [  267.568423] dockerd[856]: time=&quot;2025-09-13T18:02:03.695667320Z&quot; level=info msg=&quot;Layer sha256:03e7f65f3b30c43f3c2e54404a455052df0f20cc41e552667be3e2c0c5a32e91 cleaned up&quot;
docker # write /nix/store/49spybp2k23p892159fi937x1axk9gvz-gcc-14.3.0/libexec/gcc/aarch64-unknown-linux-gnu/14.3.0/lto1: no space left on device
docker: output:
!!! Test &quot;buildNixShellImage: home directory is writable by default&quot; failed with error: &quot;command `/nix/store/wa0af722v8fnm2d7fm9j3sxzyl4qsm36-stream-nix-shell-writable-home | docker load` failed (exit code 1)&quot;
!!! Traceback (most recent call last):
!!!   File &quot;&lt;string&gt;&quot;, line 46, in &lt;module&gt;
!!!     docker.succeed(
!!!
!!! RequestedAssertionFailed: command `/nix/store/wa0af722v8fnm2d7fm9j3sxzyl4qsm36-stream-nix-shell-writable-home | docker load` failed (exit code 1)
cleanup
kill machine (pid 9)
qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/a65r9k46dxhyx2gn60bpx7j62anjdjr7-python3-3.13.7/bin/python3.13)
kill vlan (pid 7)
(finished: cleanup, in 0.01 seconds)</pre>
