From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cligj: migrate to pyproject
Date: Fri, 17 Jul 2026 10:38:31 +0000
Message-ID: <542887.c5002262805@nixpkgs.nixlore.dev>
In-Reply-To: <542887@nixpkgs.nixlore.dev>
References: <542887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542887#issuecomment-5002262805
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 542887`
Commit: [`19a30d79d8d7d180f4bcffe9693687d3f93f4a47`](https://github.com/NixOS/nixpkgs/commit/19a30d79d8d7d180f4bcffe9693687d3f93f4a47) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19a30d79d8d7d180f4bcffe9693687d3f93f4a47..pull/542887/head))
Merge: [`3dbde2e1e1d8186d0677216ce58230e1c7ea624e`](https://github.com/NixOS/nixpkgs/commit/3dbde2e1e1d8186d0677216ce58230e1c7ea624e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/29570872537/attempts/1

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- pyspread
- python313Packages.bsuite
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
- python314Packages.inequality
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.plotnine

  :white_check_mark: 51 packages built:

- cai
- overturemaps
- python313Packages.alphashape
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.cligj
- python313Packages.crawl4ai
- python313Packages.fiona
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.libpysal
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pyogrio
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.alphashape
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.cligj
- python314Packages.crawl4ai
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.libpysal
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.pyogrio
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx

---
### `aarch64-linux`

  :x: 23 packages failed to build:

- pyspread
- python313Packages.alphashape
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
- python314Packages.alphashape
- python314Packages.bsuite
- python314Packages.crawl4ai
- python314Packages.inequality
- python314Packages.lida
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.plotnine

  :white_check_mark: 47 packages built:

- cai
- overturemaps
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.cligj
- python313Packages.fiona
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.libpysal
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pyogrio
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.cligj
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.libpysal
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.pyogrio
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.streamlit-folium
- python314Packages.wktutils
- supercell-wx

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 10 packages failed to build:

- python313Packages.alphashape
- python313Packages.bsuite
- python313Packages.odc-stac
- python313Packages.pandera
- python313Packages.plotnine
- python314Packages.alphashape
- python314Packages.bsuite
- python314Packages.odc-stac
- python314Packages.pandera
- python314Packages.plotnine

  :white_check_mark: 52 packages built:

- cai
- overturemaps
- python313Packages.async-geotiff
- python313Packages.async-tiff
- python313Packages.cligj
- python313Packages.fiona
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.morecantile
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.osmnx
- python313Packages.pyogrio
- python313Packages.rasterio
- python313Packages.rio-stac
- python313Packages.rio-tiler
- python313Packages.rioxarray
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.async-geotiff
- python314Packages.async-tiff
- python314Packages.cligj
- python314Packages.fiona
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.morecantile
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.osmnx
- python314Packages.pyogrio
- python314Packages.rasterio
- python314Packages.rio-stac
- python314Packages.rio-tiler
- python314Packages.rioxarray
- python314Packages.streamlit-folium
- python314Packages.wktutils
