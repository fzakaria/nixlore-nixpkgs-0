From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyogrio: 0.11.0 -> 0.11.1
Date: Sun, 03 Aug 2025 20:15:09 +0000
Message-ID: <430605.c3148673301@nixpkgs.nixlore.dev>
In-Reply-To: <430605@nixpkgs.nixlore.dev>
References: <430605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430605#issuecomment-3148673301
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430605`
Commit: `f441c08dc04b1a3c7f6b379c19bfbd0f80c84348`

---
### `x86_64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python312Packages.lida
- python312Packages.lida.dist
- python313Packages.lida
- python313Packages.lida.dist

  :x: 16 packages failed to build:

- python312Packages.odc-geo
- python312Packages.odc-geo.dist
- python312Packages.odc-loader
- python312Packages.odc-loader.dist
- python312Packages.odc-stac
- python312Packages.odc-stac.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.pandera
- python313Packages.pandera.dist

  :white_check_mark: 64 packages built:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.folium
- python312Packages.folium.dist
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
- python312Packages.mapclassify
- python312Packages.mapclassify.dist
- python312Packages.momepy
- python312Packages.momepy.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.pyogrio
- python312Packages.pyogrio.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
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
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.pyogrio
- python313Packages.pyogrio.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist

---

Error logs: `x86_64-darwin`

python312Packages.odc-geo
<pre>E         Use -v to get more diff

tests/test_bbox.py:116: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /private/tmp/nix-build-python3.12-odc-geo-0.4.10.drv-0/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

tests/test_geom.py::test_filter
  /nix/store/qinhpyfnflcal1q7wicf54gx62dwbysg-python3.12-shapely-2.1.0/lib/python3.12/site-packages/shapely/set_operations.py:451: RuntimeWarning: invalid value encountered in union
    return lib.union(a, b, **kwargs)

tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None]
  /nix/store/i64jf4prf1i0c2iyrvd8r7zh252nkb0i-python3.12-rasterio-1.4.3/lib/python3.12/site-packages/rasterio/warp.py:387: NotGeoreferencedWarning: Dataset has no geotransform, gcps, or rpcs. The identity matrix will be returned.
    dest = _reproject(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_bbox.py::test_map_bounds - assert ((-19.9999999..., (0.0, 24.0)) == ((-20, -10), (0, 24))
= 1 failed, 672 passed, 11 skipped, 79 deselected, 1 xfailed, 3 warnings in 207.33s (0:03:27) =</pre>

python313Packages.odc-geo
<pre>
tests/test_bbox.py:116: AssertionError
=============================== warnings summary ===============================
tests/test_geom.py::test_gen_test_image_xy
  /private/tmp/nix-build-python3.13-odc-geo-0.4.10.drv-0/source/odc/geo/testutils.py:122: RuntimeWarning: invalid value encountered in cast
    return a.astype(ii.dtype)

tests/test_geom.py::test_filter
  /nix/store/yw8phyv4w1dra0csvnva2am1qrs2b8hs-python3.13-shapely-2.1.0/lib/python3.13/site-packages/shapely/set_operations.py:451: RuntimeWarning: invalid value encountered in union
    return lib.union(a, b, **kwargs)

tests/test_xr_interop.py::test_xr_reproject[xx_chunks1-None]
tests/test_xr_interop.py::test_xr_reproject[xx_chunks2-None]
  /nix/store/3y3cihgg4j6q98qg30cg8lmclsqw4wqg-python3.13-rasterio-1.4.3/lib/python3.13/site-packages/rasterio/warp.py:387: NotGeoreferencedWarning: Dataset has no geotransform, gcps, or rpcs. The identity matrix will be returned.
    dest = _reproject(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_bbox.py::test_map_bounds - assert ((-19.9999999..., (0.0, 24.0)) == ((-20, -10), (0, 24))
= 1 failed, 672 passed, 11 skipped, 79 deselected, 1 xfailed, 4 warnings in 540.10s (0:09:00) =</pre>
