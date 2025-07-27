From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 14.4.3 -> 14.6.1
Date: Sun, 27 Jul 2025 19:21:30 +0000
Message-ID: <427735.c3124675564@nixpkgs.nixlore.dev>
In-Reply-To: <427735@nixpkgs.nixlore.dev>
References: <427735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427735#issuecomment-3124675564
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427735`
Commit: `da80a269bb878fbaf11e185f2deb835d1bb6f873`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- pytrainer
- pytrainer.dist

  :x: 10 packages failed to build:

- apacheHttpdPackages.mod_tile (apacheHttpdPackages_2_4.mod_tile)
- froide (python313Packages.froide)
- froide.dist (python313Packages.froide.dist)
- osmscout-server
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.rioxarray
- python312Packages.rioxarray.dist
- python313Packages.rioxarray
- python313Packages.rioxarray.dist

  :white_check_mark: 177 packages built:

- armadillo
- cloudcompare
- entwine
- froide-govplan
- froide-govplan.dist
- gdal (python313Packages.gdal)
- gmt
- gnss-sdr
- gplates
- grass
- haskellPackages.hgdal
- haskellPackages.hgdal.doc
- in-formant
- mapcache
- mapnik
- mapproxy
- mapproxy.dist
- mapserver
- merkaartor
- mysql-workbench
- octavePackages.mapping
- openmolcas
- openorienteering-mapper
- otb
- paraview
- pdal
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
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
- python312Packages.fiona
- python312Packages.fiona.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.gdal
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geodatasets
- python312Packages.geodatasets.dist
- python312Packages.geopandas
- python312Packages.geopandas.dist
- python312Packages.geoparquet
- python312Packages.geoparquet.dist
- python312Packages.inequality
- python312Packages.inequality.dist
- python312Packages.libpysal
- python312Packages.libpysal.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.morecantile
- python312Packages.morecantile.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pygmt
- python312Packages.pygmt.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.pyotb
- python312Packages.pyotb.dist
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python312Packages.rasterio
- python312Packages.rasterio.dist
- python312Packages.rio-stac
- python312Packages.rio-stac.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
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
- python313Packages.fiona
- python313Packages.fiona.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pygmt
- python313Packages.pygmt.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.pyotb
- python313Packages.pyotb.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
- python313Packages.rasterio
- python313Packages.rasterio.dist
- python313Packages.rio-stac
- python313Packages.rio-stac.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- qgis
- qgis-ltr
- qmapshack
- saga
- sumo
- supercell-wx
- survex
- therion
- tunnelx
- udig
- valhalla
- vpv

---

Error logs: `x86_64-linux`

apacheHttpdPackages.mod_tile
<pre>21/25 Test #19: status_and_dirty_webp ............   Passed    3.40 sec
      Start 20: remove_tile_webp
22/25 Test #20: remove_tile_webp .................   Passed    0.01 sec
      Start 23: stop_renderd
23/25 Test #23: stop_renderd .....................   Passed    0.08 sec
      Start 24: stop_httpd
24/25 Test #24: stop_httpd .......................   Passed    0.05 sec
      Start 25: clear_dirs
25/25 Test #25: clear_dirs .......................   Passed    0.06 sec

88% tests passed, 3 tests failed out of 25

Total Test time (real) = 242.25 sec

The following tests FAILED:
          6 - render_expired (Timeout)
          7 - render_list (Timeout)
          8 - render_old (Timeout)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>

froide
<pre>checking for references to /build/ in /nix/store/qyv0wqdrcr256zxipk1mr0b37a4qpras-froide-0-unstable-2025-07-01-dist...
patching script interpreter paths in /nix/store/qyv0wqdrcr256zxipk1mr0b37a4qpras-froide-0-unstable-2025-07-01-dist
Rewriting #! /nix/store/gkwbw9nzbkbz298njbn3577zmrnglbbi-bash-5.3p0/bin/bash -e to #!/nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
/nix/store/1shr16l4v98qqiv196r9i9pjwzrsnhd0-postgresql-test-hook/nix-support/setup-hook: line 52: type: initdb: not found
initdb not found. Did you add postgresql to the nativeCheckInputs?</pre>

python312Packages.rioxarray
<pre>test/integration/test_integration_rioxarray.py::test_to_raster__dataset__mask_and_scale[None-True]
  /build/source/test/integration/test_integration_rioxarray.py:1896: SerializationWarning: variable 'air_temperature' has _Unsigned attribute but is not of integer type. Ignoring attribute.
    with rioxarray.open_rasterio(

test/integration/test_integration_rioxarray.py::test_write_nodata__different_dtype[-1.1_1]
  /nix/store/2i76abyx06asxr2k3rgsp8zx647qj38h-python3-3.12.11/lib/python3.12/copy.py:118: RuntimeWarning: deallocating CachingFileManager(<class 'netCDF4._netCDF4.Dataset'>, '/build/source/test/test_data/input/test_find_crs.nc', mode='r', kwargs={'clobber': True, 'diskless': False, 'persist': False, 'format': 'NETCDF4'}, manager_id='ba27533a-402e-43f6-bbed-38093ec8f7fa'), but file is not already closed. This may indicate a bug.
    def deepcopy(x, memo=None, _nil=[]):

test/integration/test_integration_xarray_plugin.py::test_xarray_open_dataset[kwargs2]
  /nix/store/6in6gxsvgw35z3wkqr1x4wcmbvr9w3q9-python3.12-xarray-2025.04.0/lib/python3.12/site-packages/xarray/core/indexes.py:1640: RuntimeWarning: deallocating CachingFileManager(<function open at 0x7fff609b7600>, '/build/source/test/test_data/input/cog.tif', mode='r', kwargs={'sharing': False}, manager_id='c5ced368-d9f1-40bc-9c29-480cbcaaa341'), but file is not already closed. This may indicate a bug.
    if any(not isinstance(idx, index_type) for idx in indexes.values()):

test/integration/test_integration_xarray_plugin.py::test_xarray_open_dataset[kwargs2]
  /nix/store/6in6gxsvgw35z3wkqr1x4wcmbvr9w3q9-python3.12-xarray-2025.04.0/lib/python3.12/site-packages/xarray/core/indexes.py:1640: RuntimeWarning: deallocating CachingFileManager(<function open at 0x7fff609b7600>, '/build/source/test/test_data/input/cog.tif', mode='r', kwargs={'sharing': False}, manager_id='2576f1e7-f255-4de9-af54-321e31eef752'), but file is not already closed. This may indicate a bug.
    if any(not isinstance(idx, index_type) for idx in indexes.values()):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration_merge.py::test_merge_datasets__mask_and_scale[True] - AssertionError:
= 1 failed, 456 passed, 17 skipped, 18 deselected, 1 xfailed, 2 xpassed, 203 warnings in 45.18s =</pre>

python313Packages.rioxarray
<pre>test/integration/test_integration_rioxarray.py::test_write_nodata__encoded
  /nix/store/9yh9ak97gn659bk4d3n411fx6c0ng7s2-python3-3.13.5/lib/python3.13/typing.py:2371: RuntimeWarning: deallocating CachingFileManager(<class 'netCDF4._netCDF4.Dataset'>, '/build/source/test/test_data/input/test_find_crs.nc', mode='r', kwargs={'clobber': True, 'diskless': False, 'persist': False, 'format': 'NETCDF4'}, manager_id='d5abff90-2f6f-423b-bcec-277d748885ec'), but file is not already closed. This may indicate a bug.
    def cast(typ, val):

test/integration/test_integration_xarray_plugin.py::test_xarray_open_dataset__drop_variables
  /nix/store/mwyjpafg7qdrpr7izlqgjlnbqhiczv7i-python3.13-xarray-2025.04.0/lib/python3.13/site-packages/xarray/core/dtypes.py:198: RuntimeWarning: deallocating CachingFileManager(<function open at 0x7fff5be31080>, '/build/source/test/test_data/input/cog.tif', mode='r', kwargs={'sharing': False}, manager_id='2b9dba5d-a072-4187-ab98-a88bebad15d0'), but file is not already closed. This may indicate a bug.
    return any(np.issubdtype(dtype, kind) for kind in kinds)

test/integration/test_integration_xarray_plugin.py::test_xarray_open_dataset__drop_variables
  /nix/store/mwyjpafg7qdrpr7izlqgjlnbqhiczv7i-python3.13-xarray-2025.04.0/lib/python3.13/site-packages/xarray/core/dtypes.py:198: RuntimeWarning: deallocating CachingFileManager(<function open at 0x7fff5be31080>, '/build/source/test/test_data/input/cog.tif', mode='r', kwargs={'sharing': False}, manager_id='14f348e1-fbcd-4fbe-aeb2-837fb3e4e58f'), but file is not already closed. This may indicate a bug.
    return any(np.issubdtype(dtype, kind) for kind in kinds)

test/integration/test_integration_xarray_plugin.py::test_xarray_open_dataset__drop_variables
  /nix/store/mwyjpafg7qdrpr7izlqgjlnbqhiczv7i-python3.13-xarray-2025.04.0/lib/python3.13/site-packages/xarray/core/dtypes.py:198: RuntimeWarning: deallocating CachingFileManager(<function open at 0x7fff5be31080>, '/build/source/test/test_data/input/cog.tif', mode='r', kwargs={'sharing': False}, manager_id='1c74232f-37b9-4d5a-a5ea-1d5bf59cf12d'), but file is not already closed. This may indicate a bug.
    return any(np.issubdtype(dtype, kind) for kind in kinds)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_integration_merge.py::test_merge_datasets__mask_and_scale[True] - AssertionError:
= 1 failed, 456 passed, 17 skipped, 18 deselected, 1 xfailed, 2 xpassed, 206 warnings in 40.67s =</pre>

The failed ones are already failing on master.
