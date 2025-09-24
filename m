From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pixelmatch: init at 0.3.0 and fix folium
Date: Wed, 24 Sep 2025 09:33:14 +0000
Message-ID: <439528.c3327441321@nixpkgs.nixlore.dev>
In-Reply-To: <439528@nixpkgs.nixlore.dev>
References: <439528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439528#issuecomment-3327441321
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439528`
Commit: `adbd73d8e6d0b54414d9a351e26135a848fd64c2`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist

  :white_check_mark: 71 packages built:

- python312Packages.folium
- python312Packages.folium.dist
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
- python312Packages.pixelmatch
- python312Packages.pixelmatch.dist
- python312Packages.plotnine
- python312Packages.plotnine.dist
- python312Packages.wktutils
- python312Packages.wktutils.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.folium
- python313Packages.folium.dist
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
- python313Packages.pixelmatch
- python313Packages.pixelmatch.dist
- python313Packages.plotnine
- python313Packages.plotnine.dist
- python313Packages.wktutils
- python313Packages.wktutils.dist
- supercell-wx

---

Error logs: `x86_64-linux`

python312Packages.msticpy
<pre>adding &#x27;msticpy/vis/vtobject_browser.py&#x27;
adding &#x27;msticpy-2.16.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;msticpy-2.16.2.dist-info/licenses/NOTICE.txt&#x27;
adding &#x27;msticpy-2.16.2.dist-info/METADATA&#x27;
adding &#x27;msticpy-2.16.2.dist-info/WHEEL&#x27;
adding &#x27;msticpy-2.16.2.dist-info/top_level.txt&#x27;
adding &#x27;msticpy-2.16.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built msticpy-2.16.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/msticpy-2.16.2...OK
Repacking wheel as ./msticpy-2.16.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for msticpy-2.16.2-py3-none-any.whl
  - azure-kusto-data&lt;=5.0.0,&gt;=4.4.0 not satisfied by version 5.0.5</pre>
