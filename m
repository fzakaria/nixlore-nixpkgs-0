From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyogrio: 0.12.1 -> 0.13.0
Date: Fri, 10 Jul 2026 08:59:10 +0000
Message-ID: <539704.c4933716543@nixpkgs.nixlore.dev>
In-Reply-To: <539704@nixpkgs.nixlore.dev>
References: <539704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539704#issuecomment-4933716543
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539704`
Commit: `9fe4774aad9ed6e15ea8a42b13888e63e503c88a`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- pyspread
- python313Packages.bsuite
- python313Packages.crawl4ai
- python313Packages.inequality
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.shimmy
- python313Packages.vmas
- python314Packages.bsuite
- python314Packages.crawl4ai
- python314Packages.inequality
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.plotnine

  :white_check_mark: 38 packages built:

- cai
- overturemaps
- python313Packages.alphashape
- python313Packages.azure-kusto-data
- python313Packages.azure-kusto-ingest
- python313Packages.fiona
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.libpysal
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pyogrio
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.azure-kusto-data
- python314Packages.azure-kusto-ingest
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.libpysal
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.pyogrio
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx
- tests.home-assistant-components.azure_data_explorer

---

python313Packages.odc-stac
<pre>        assert xx.B02.shape[0] == 1
        assert xx.B02.odc.geobox is not None
        assert xx.B02.odc.geobox.crs == &quot;EPSG:3857&quot;
&gt;       assert xx.time.dtype == &quot;datetime64[ns]&quot;
E       AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
E        +  where dtype(&#x27;&lt;M8[us]&#x27;) = &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857.dtype
E        +    where &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857 = &lt;xarray.Dataset&gt; Size: 10MB\nDimensions:      (y: 2282, x: 2284, time: 1)\nCoordinates:\n  * y            (y) float64 18k...B 3857\nData variables:\n    B02          (time, y, x) uint16 10MB dask.array&lt;chunksize=(1, 2282, 2284), meta=np.ndarray&gt;.time

tests/test_load.py:32: AssertionError
=============================== warnings summary ===============================
../../nix/store/9spl8f8knk90zhjras88yfc6b42k44h1-python3.13-xarray-2026.04.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:268
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/9spl8f8knk90zhjras88yfc6b42k44h1-python3.13-xarray-2026.04.0/lib/python3.13/site-packages/xarray/core/duck_array_ops.py:268: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 0.95s =</pre>

python314Packages.odc-stac
<pre>        assert xx.B02.shape[0] == 1
        assert xx.B02.odc.geobox is not None
        assert xx.B02.odc.geobox.crs == &quot;EPSG:3857&quot;
&gt;       assert xx.time.dtype == &quot;datetime64[ns]&quot;
E       AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
E        +  where dtype(&#x27;&lt;M8[us]&#x27;) = &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857.dtype
E        +    where &lt;xarray.DataArray &#x27;time&#x27; (time: 1)&gt; Size: 8B\narray([&#x27;2019-06-29T21:25:29.024000&#x27;], dtype=&#x27;datetime64[us]&#x27;)\nCoordinates:\n  * time         (time) datetime64[us] 8B 2019-06-29T21:25:29.024000\n    spatial_ref  int32 4B 3857 = &lt;xarray.Dataset&gt; Size: 10MB\nDimensions:      (y: 2282, x: 2284, time: 1)\nCoordinates:\n  * y            (y) float64 18k...B 3857\nData variables:\n    B02          (time, y, x) uint16 10MB dask.array&lt;chunksize=(1, 2282, 2284), meta=np.ndarray&gt;.time

tests/test_load.py:32: AssertionError
=============================== warnings summary ===============================
../../nix/store/4w4fslkvs9mibfwmzp9hqgl653rp65jl-python3.14-xarray-2026.04.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:268
tests/test_load.py::test_group_items
tests/test_model.py::test_solar_day
  /nix/store/4w4fslkvs9mibfwmzp9hqgl653rp65jl-python3.14-xarray-2026.04.0/lib/python3.14/site-packages/xarray/core/duck_array_ops.py:268: UserWarning: no explicit representation of timezones available for np.datetime64
    return data.astype(dtype, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_load.py::test_stac_load_smoketest - AssertionError: assert dtype(&#x27;&lt;M8[us]&#x27;) == &#x27;datetime64[ns]&#x27;
= 1 failed, 73 passed, 1 skipped, 9 deselected, 1 xfailed, 3 warnings in 1.00s =</pre>
