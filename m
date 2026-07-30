From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopy: 2.4.1 -> 2.5.0
Date: Thu, 30 Jul 2026 20:08:30 +0000
Message-ID: <542570.c5135752830@nixpkgs.nixlore.dev>
In-Reply-To: <542570@nixpkgs.nixlore.dev>
References: <542570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542570#issuecomment-5135752830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542570`
Commit: `b030adbe571c302949c5dfed00a4851e5c219bed`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- authentik
- python313Packages.crawl4ai
- python313Packages.pandera
- python314Packages.crawl4ai
- python314Packages.pandera

  :white_check_mark: 67 packages built:

- cai
- ghunt
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- overturemaps
- pyspread
- python313Packages.aemet-opendata
- python313Packages.alphashape
- python313Packages.avwx-engine
- python313Packages.bsuite
- python313Packages.django-haystack
- python313Packages.env-canada
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.geopy
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.lida
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.plotnine
- python313Packages.pyipma
- python313Packages.ritassist
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.aemet-opendata
- python314Packages.alphashape
- python314Packages.avwx-engine
- python314Packages.bsuite
- python314Packages.django-haystack
- python314Packages.env-canada
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.geopy
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.plotnine
- python314Packages.pyipma
- python314Packages.ritassist
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx
- tests.home-assistant-components.aemet
- tests.home-assistant-components.aprs
- tests.home-assistant-components.environment_canada
- tests.home-assistant-components.ipma

---

python313Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7070 warnings in 438.02s (0:07:18) =</pre>

python314Packages.pandera
<pre>    if strategy:

tests/strategies/test_strategies.py: 30 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;float16&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py::test_field_element_strategy[data_type21]
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(builds(timedelta64, integers(min_value=-4_611_686_018_427_387_903, max_value=4_611_686_018_427_387_903), just(&#x27;ns&#x27;))) is always True, did you mean to draw a value?
    if strategy:

tests/strategies/test_strategies.py: 60 warnings
  /build/source/pandera/strategies/pandas_strategies.py:818: HypothesisWarning: bool(from_dtype(dtype(&#x27;int64&#x27;), allow_nan=False, allow_infinity=False)) is always True, did you mean to draw a value?
    if strategy:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/ibis/test_ibis_check.py::test_ibis_custom_check - assert False
 +  where False = equals(  column1 column2\n0    None    None)
 +    where equals =   column1 column2\n0     NaN     NaN.equals
= 1 failed, 4158 passed, 17 skipped, 22 deselected, 29 xfailed, 7068 warnings in 494.45s (0:08:14) =</pre>
