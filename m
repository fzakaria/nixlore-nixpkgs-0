From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geodatasets: 2026.1.0 -> 2026.5.0
Date: Sun, 17 May 2026 06:01:32 +0000
Message-ID: <519528.c4469538357@nixpkgs.nixlore.dev>
In-Reply-To: <519528@nixpkgs.nixlore.dev>
References: <519528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519528#issuecomment-4469538357
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519528`
Commit: [`de80858ddff0e85dbbc7b375d4e45ea320168d3c`](https://github.com/NixOS/nixpkgs/commit/de80858ddff0e85dbbc7b375d4e45ea320168d3c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de80858ddff0e85dbbc7b375d4e45ea320168d3c..pull/519528/head))
Merge: [`6fe87e94c9333d29216e42c2dea21c2c47d182b3`](https://github.com/NixOS/nixpkgs/commit/6fe87e94c9333d29216e42c2dea21c2c47d182b3)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/25982849529

---
### `x86_64-linux`

  :white_check_mark: 36 packages built:

- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist

---
### `aarch64-linux`

  :white_check_mark: 36 packages built:

- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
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
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.inequality
- python313Packages.inequality.dist
- python313Packages.mapclassify
- python313Packages.mapclassify.dist
- python313Packages.momepy
- python313Packages.momepy.dist
- python314Packages.inequality
- python314Packages.inequality.dist
- python314Packages.mapclassify
- python314Packages.mapclassify.dist
- python314Packages.momepy
- python314Packages.momepy.dist

  :white_check_mark: 24 packages built:

- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.geodatasets
- python313Packages.geodatasets.dist
- python313Packages.libpysal
- python313Packages.libpysal.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python314Packages.folium
- python314Packages.folium.dist
- python314Packages.geodatasets
- python314Packages.geodatasets.dist
- python314Packages.libpysal
- python314Packages.libpysal.dist
- python314Packages.msticpy
- python314Packages.msticpy.dist
- python314Packages.osmnx
- python314Packages.osmnx.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist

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
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 16.01s ===========</pre>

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
=========== 24 failed, 60 passed, 2 deselected, 8 warnings in 7.92s ============</pre>
