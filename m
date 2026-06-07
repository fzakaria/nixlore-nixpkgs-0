From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.geopy: migrate to pyproject, use finalAttrs, enable structuredAttrs
Date: Sun, 07 Jun 2026 13:34:55 +0000
Message-ID: <529119.c4642826043@nixpkgs.nixlore.dev>
In-Reply-To: <529119@nixpkgs.nixlore.dev>
References: <529119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529119#issuecomment-4642826043
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529119`
Commit: [`2b9c91709ba11cfc4aef78c3bfb24fbc847ccc91`](https://github.com/NixOS/nixpkgs/commit/2b9c91709ba11cfc4aef78c3bfb24fbc847ccc91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b9c91709ba11cfc4aef78c3bfb24fbc847ccc91..pull/529119/head))
Merge: [`c4d8f24cc29bbe49888a3f648c873ab6c28d8ead`](https://github.com/NixOS/nixpkgs/commit/c4d8f24cc29bbe49888a3f648c873ab6c28d8ead)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/27092451488

---
### `x86_64-linux`

  :white_check_mark: 66 packages built:

- authentik
- ghunt
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- overturemaps
- pyspread
- python313Packages.aemet-opendata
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
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pyipma
- python313Packages.ritassist
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.aemet-opendata
- python314Packages.avwx-engine
- python314Packages.bsuite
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
- python314Packages.pandera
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
### `aarch64-linux`

  :white_check_mark: 66 packages built:

- authentik
- ghunt
- mailman-web (mailmanPackages.web)
- mailmanPackages.hyperkitty
- overturemaps
- pyspread
- python313Packages.aemet-opendata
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
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pyipma
- python313Packages.ritassist
- python313Packages.shimmy
- python313Packages.streamlit-folium
- python313Packages.vmas
- python313Packages.wktutils
- python314Packages.aemet-opendata
- python314Packages.avwx-engine
- python314Packages.bsuite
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
- python314Packages.pandera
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 52 packages built:

- ghunt
- overturemaps
- python313Packages.aemet-opendata
- python313Packages.avwx-engine
- python313Packages.bsuite
- python313Packages.env-canada
- python313Packages.folium
- python313Packages.geoarrow-pyarrow
- python313Packages.geodatasets
- python313Packages.geopandas
- python313Packages.geoparquet
- python313Packages.geopy
- python313Packages.inequality
- python313Packages.libpysal
- python313Packages.mapclassify
- python313Packages.momepy
- python313Packages.msticpy
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python313Packages.osmnx
- python313Packages.pandera
- python313Packages.plotnine
- python313Packages.pyipma
- python313Packages.ritassist
- python313Packages.streamlit-folium
- python313Packages.wktutils
- python314Packages.aemet-opendata
- python314Packages.avwx-engine
- python314Packages.bsuite
- python314Packages.env-canada
- python314Packages.folium
- python314Packages.geoarrow-pyarrow
- python314Packages.geodatasets
- python314Packages.geopandas
- python314Packages.geoparquet
- python314Packages.geopy
- python314Packages.inequality
- python314Packages.libpysal
- python314Packages.mapclassify
- python314Packages.momepy
- python314Packages.msticpy
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac
- python314Packages.osmnx
- python314Packages.pandera
- python314Packages.plotnine
- python314Packages.pyipma
- python314Packages.ritassist
- python314Packages.streamlit-folium
- python314Packages.wktutils
