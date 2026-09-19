From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyiceberg: 0.11.1 -> 0.12.0
Date: Sat, 19 Sep 2026 20:18:25 +0000
Message-ID: <560480.c5745010232@nixpkgs.nixlore.dev>
In-Reply-To: <560480@nixpkgs.nixlore.dev>
References: <560480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560480#issuecomment-5745010232
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560480`
Commit: `c313772d3a3dfd0a72cb0646de5722d5ec6644f5`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  ✅ 46 packages built:

- apache-airflow
- exegol
- python313Packages.geoarrow-pyarrow
- crewai
- python313Packages.pandas-stubs
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.pyiceberg-core
- python313Packages.crewai
- python313Packages.pandantic
- python313Packages.storage3
- python313Packages.layoutparser
- python313Packages.mlcroissant
- python313Packages.supabase
- python314Packages.geoarrow-pyarrow
- contact
- python313Packages.meshtastic
- meshtastic
- python314Packages.meshtastic
- python314Packages.crewai
- python314Packages.pandas-stubs
- python314Packages.layoutparser
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.pandantic
- python314Packages.pandera
- python313Packages.markitdown
- pandera
- python313Packages.pandera
- markitdown
- python313Packages.unstructured-inference
- python314Packages.markitdown
- tocpdf
- python314Packages.mlcroissant
- python314Packages.unstructured-inference
- markitdown-mcp
- python313Packages.tensorflow-datasets
- python313Packages.dm-sonnet
- python313Packages.clu
- adscan
- alpaca
- convertx
- unstructured-api

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- python313Packages.daft
- python314Packages.daft
- convertx

  ✅ 39 packages built:

- apache-airflow
- python313Packages.geoarrow-pyarrow
- exegol
- python313Packages.pandas-stubs
- python313Packages.pandantic
- python313Packages.mlcroissant
- crewai
- python313Packages.crewai
- python313Packages.layoutparser
- python313Packages.meshtastic
- meshtastic
- contact
- pandera
- python313Packages.markitdown
- markitdown-mcp
- markitdown
- python313Packages.pdfplumber
- python313Packages.pyiceberg
- python313Packages.pyiceberg-core
- python313Packages.storage3
- python313Packages.pandera
- python314Packages.crewai
- python314Packages.geoarrow-pyarrow
- python313Packages.supabase
- python314Packages.meshtastic
- python314Packages.layoutparser
- python314Packages.pandas-stubs
- python314Packages.markitdown
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.pandera
- python314Packages.pandantic
- tocpdf
- adscan
- python314Packages.mlcroissant
- alpaca

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python313Packages.daft
- python314Packages.daft

  ✅ 33 packages built:

- apache-airflow
- exegol
- python313Packages.pyiceberg-core
- pandera
- python313Packages.geoarrow-pyarrow
- python313Packages.pyiceberg
- python313Packages.storage3
- python313Packages.supabase
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.pyiceberg
- python314Packages.pyiceberg-core
- python314Packages.storage3
- python314Packages.supabase
- python314Packages.geoarrow-pyarrow
- python313Packages.pandas-stubs
- python314Packages.pandantic
- python313Packages.pandantic
- python313Packages.pdfplumber
- python313Packages.pandera
- python314Packages.layoutparser
- python313Packages.layoutparser
- tocpdf
- python313Packages.mlcroissant
- python314Packages.mlcroissant
- python314Packages.markitdown
- markitdown
- python313Packages.markitdown
- markitdown-mcp
- python314Packages.unstructured-inference
- python313Packages.unstructured-inference
- unstructured-api

---

python313Packages.daft
<pre>setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: daft
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
Disabled tests path glob &quot;test_type_promotion_float_to_double&quot; does not match any paths. Aborting</pre>

---

python313Packages.daft
<pre>shrinking /nix/store/yj098kg31bs4x8zzdy8v0qizdlpsjc2j-python3.13-daft-0.7.25/lib/python3.13/site-packages/daft/daft.abi3.so
checking for references to /build/ in /nix/store/yj098kg31bs4x8zzdy8v0qizdlpsjc2j-python3.13-daft-0.7.25...
patching script interpreter paths in /nix/store/yj098kg31bs4x8zzdy8v0qizdlpsjc2j-python3.13-daft-0.7.25
stripping (with command strip and flags -S -p) in /nix/store/yj098kg31bs4x8zzdy8v0qizdlpsjc2j-python3.13-daft-0.7.25/lib /nix/store/yj098kg31bs4x8zzdy8v0qizdlpsjc2j-python3.13-daft-0.7.25/bin
Rewriting #!/nix/store/s81lcrdqrwmvnqdl8h7m711xafjdx17f-python3-3.13.15/bin/python3.13 to #!/nix/store/s81lcrdqrwmvnqdl8h7m711xafjdx17f-python3-3.13.15
wrapping `/nix/store/yj098kg31bs4x8zzdy8v0qizdlpsjc2j-python3.13-daft-0.7.25/bin/daft&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: daft
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
/nix/store/7h2i1g9gwpff4xkzs3h1i5zl369cjgns-python-metadata-check-hook.sh/nix-support/setup-hook: line 25: /nix/store/ri1jqz7k1xgn0zlwispsdjyvq2z4qksc-python3-3.13.15-env/bin/python3.13: No such file or directory</pre>

python314Packages.daft
<pre>Rewriting #!/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7/bin/python3.14 to #!/nix/store/3fl7bdkdxk2k4nssy1d1161isbzn6bsr-python3-3.14.7
wrapping `/nix/store/40jz17468j69nmpvfb1c5wxy776naxs4-python3.14-daft-0.7.25/bin/daft&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: daft
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
setting known thread variables to default: 1
 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 BLIS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 NUMBA_NUM_THREADS=1 NUMEXPR_NUM_THREADS=1
Disabled tests path glob &quot;test_type_promotion_float_to_double&quot; does not match any paths. Aborting</pre>
