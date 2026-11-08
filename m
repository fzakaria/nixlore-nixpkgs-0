From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geopandas: 1.1.4 -> 1.2.0
Date: Sun, 08 Nov 2026 16:25:58 +0000
Message-ID: <584702.c6723993294@nixpkgs.nixlore.dev>
In-Reply-To: <584702@nixpkgs.nixlore.dev>
References: <584702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584702#issuecomment-6723993294
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 6ebaac482be26cbbda835e7674267fcf01d67291 → 8baca62aaeeb1af7539bc9dd88aa040513b4ae71

Expand this for a reproducible command.
```sh
npb --base 6ebaac482be26cbbda835e7674267fcf01d67291 --head bd3a5ec55c5deca9b4f6b5bd1c41f8afe4adde3e --patch bd3a5ec55c5deca9b4f6b5bd1c41f8afe4adde3e...8baca62aaeeb1af7539bc9dd88aa040513b4ae71 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 21 packages
- `adscan`
- `alpaca`
- `convertx`
- `crewai`
- `hindsight-api-slim`
- `markitdown-mcp`
- `markitdown`
- `python313Packages.bsuite.tests.check`
- `python313Packages.clu`
- `python313Packages.crewai`
- `python313Packages.daft`
- `python313Packages.dm-sonnet`
- `python313Packages.markitdown`
- `python313Packages.mlcroissant`
- `python313Packages.msticpy`
- `python313Packages.tensorflow-datasets`
- `python314Packages.crewai`
- `python314Packages.daft`
- `python314Packages.markitdown`
- `python314Packages.mlcroissant`
- `python314Packages.msticpy`

🚫 → ✅ · 74 packages
- `aclpubcheck.tests.example-pdf`
- `aclpubcheck`
- `cai`
- `cgt-calc`
- `contact`
- `exegol`
- `fittrackee`
- `meshtastic`
- `overturemaps`
- `pandera`
- `pyspread`
- `python313Packages.alphashape`
- `python313Packages.bsuite`
- `python313Packages.folium`
- `python313Packages.geoarrow-pyarrow`
- `python313Packages.geodatasets`
- `python313Packages.geoparquet`
- `python313Packages.inequality`
- `python313Packages.layoutparser`
- `python313Packages.libpysal`
- `python313Packages.lida`
- `python313Packages.mapclassify`
- `python313Packages.meshtastic`
- `python313Packages.momepy`
- `python313Packages.odc-geo`
- `python313Packages.odc-loader`
- `python313Packages.odc-stac`
- `python313Packages.osmnx`
- `python313Packages.pandantic`
- `python313Packages.pandas-stubs`
- `python313Packages.pandera`
- `python313Packages.pdfplumber`
- `python313Packages.plotnine`
- `python313Packages.pyiceberg`
- `python313Packages.shimmy`
- `python313Packages.storage3`
- `python313Packages.streamlit-folium`
- `python313Packages.supabase`
- `python313Packages.unstructured-inference`
- `python313Packages.vmas`
- `python313Packages.wktutils`
- `python314Packages.alphashape`
- `python314Packages.bsuite`
- `python314Packages.folium`
- `python314Packages.geoarrow-pyarrow`
- `python314Packages.geodatasets`
- `python314Packages.geoparquet`
- `python314Packages.inequality`
- `python314Packages.layoutparser`
- `python314Packages.libpysal`
- `python314Packages.lida`
- `python314Packages.mapclassify`
- `python314Packages.meshtastic`
- `python314Packages.momepy`
- `python314Packages.odc-geo`
- `python314Packages.odc-loader`
- `python314Packages.odc-stac`
- `python314Packages.osmnx`
- `python314Packages.pandantic`
- `python314Packages.pandas-stubs`
- `python314Packages.pandera`
- `python314Packages.pdfplumber`
- `python314Packages.plotnine`
- `python314Packages.pyiceberg`
- `python314Packages.shimmy`
- `python314Packages.storage3`
- `python314Packages.streamlit-folium`
- `python314Packages.supabase`
- `python314Packages.unstructured-inference`
- `python314Packages.vmas`
- `python314Packages.wktutils`
- `supercell-wx`
- `tocpdf`
- `unstructured-api`

❌ → ✅ · 2 packages
- `python313Packages.geopandas`
- `python314Packages.geopandas`

---

So it appears that the remaining build failures are due to other dependencies failing to build, not geopandas.
