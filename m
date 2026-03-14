From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopandas: 1.1.2 -> 1.1.3
Date: Sat, 14 Mar 2026 16:35:42 +0000
Message-ID: <499860.c4060843426@nixpkgs.nixlore.dev>
In-Reply-To: <499860@nixpkgs.nixlore.dev>
References: <499860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499860#issuecomment-4060843426
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499860`
Commit: `9a86a5e21b41f06300f833d0d53e3a6c3225e7bb`

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.lida
- python313Packages.lida.dist
- python314Packages.geoarrow-pandas
- python314Packages.geoarrow-pandas.dist
- python314Packages.lida
- python314Packages.lida.dist

  :x: 24 packages failed to build:

- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python313Packages.odc-loader
- python313Packages.odc-loader.dist
- python313Packages.odc-stac
- python313Packages.odc-stac.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.odc-loader
- python314Packages.odc-loader.dist
- python314Packages.odc-stac
- python314Packages.odc-stac.dist
- python314Packages.pandera
- python314Packages.pandera.dist

  :white_check_mark: 53 packages built:

- nixpkgs-manual
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.geopandas
- python313Packages.geopandas.dist
- python313Packages.geoparquet
- python313Packages.geoparquet.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.odc-geo
- python313Packages.odc-geo.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geoarrow-pyarrow
- python314Packages.geoarrow-pyarrow.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.geopandas
- python314Packages.geopandas.dist
- python314Packages.geoparquet
- python314Packages.geoparquet.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.odc-geo
- python314Packages.odc-geo.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.plotnine
- python314Packages.plotnine.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.wktutils
- python314Packages.wktutils.dist

---

Error logs: `aarch64-darwin`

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
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 4.82s ============</pre>

python313Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provided, or not known&gt;

/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/urllib/request.py:1322: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
================= 130 passed, 2 deselected, 2 errors in 1.65s ==================</pre>

python313Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/builds/nix-23293-3160127212/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/builds/nix-23293-3160127212/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/var/nix/builds/nix-23293-3160127212/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8395 warnings in 126.78s (0:02:06) =</pre>

python314Packages.mapclassify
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
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 4.94s ============</pre>

python314Packages.odc-loader
<pre>            if proxy_auth_hdr in headers:
                tunnel_headers[proxy_auth_hdr] = headers[proxy_auth_hdr]
                # Proxy-Authorization should not be sent to origin
                # server.
                del headers[proxy_auth_hdr]
            h.set_tunnel(req._tunnel_host, headers=tunnel_headers)

        try:
            try:
                h.request(req.get_method(), req.selector, req.data, headers,
                          encode_chunked=req.has_header(&#x27;Transfer-encoding&#x27;))
            except OSError as err: # timeout error
&gt;               raise URLError(err)
E               urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provided, or not known&gt;

/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/python3.14/urllib/request.py:1324: URLError
=========================== short test summary info ============================
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[None] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
ERROR src/odc/loader/test_memreader.py::test_memreader_aux[chunks1] - urllib.error.URLError: &lt;urlopen error [Errno 8] nodename nor servname provi...
================= 130 passed, 2 deselected, 2 errors in 1.53s ==================</pre>

python314Packages.pandera
<pre>tests/strategies/test_strategies.py: 60 warnings
  /nix/var/nix/builds/nix-23293-3160129572/source/pandera/strategies/pandas_strategies.py:759: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 840 warnings
  /nix/var/nix/builds/nix-23293-3160129572/source/tests/strategies/test_strategies.py:759: FutureWarning: The behavior of DataFrame.sum with axis=None is deprecated, in a future version this will reduce over both axes and return a scalar. To retain the old behavior, pass axis=0 (or do not pass axis)
    assert example.isna().sum(axis=None).item() &gt;= 0

tests/strategies/test_strategies.py: 767 warnings
  /nix/var/nix/builds/nix-23293-3160129572/source/tests/strategies/test_strategies.py:900: FutureWarning: DataFrame.applymap has been deprecated. Use DataFrame.map instead.
    return pandas_obj.applymap(lambda x: min_val &lt;= x &lt;= max_val)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_parses_correctly[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_primary_key[frictionless_schema1] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
FAILED tests/io/test_pandas_io.py::test_frictionless_schema_with_description_and_title[frictionless_schema0] - ImportError: Frictionless schema parsing requires &#x27;frictionless&#x27; to be installed. Please install &#x27;frictionless&#x27; to use this feature.
= 5 failed, 4045 passed, 4 skipped, 29 deselected, 29 xfailed, 8394 warnings in 125.83s (0:02:05) =</pre>
