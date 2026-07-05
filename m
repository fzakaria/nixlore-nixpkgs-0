From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vllm: 0.16.0 -> 0.24.0
Date: Sun, 05 Jul 2026 16:13:01 +0000
Message-ID: <498040.c4886692525@nixpkgs.nixlore.dev>
In-Reply-To: <498040@nixpkgs.nixlore.dev>
References: <498040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498040#issuecomment-4886692525
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is building for me now. nixpkgs-review is noisy but I assume lots of the failures are preexisting. I haven't checked.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498040 --checkout commit`
Commit: d23404f7c384821dcf2f3e50b321740179b151f9

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.llama-index-readers-docling
- python313Packages.reflex-chakra
- python314Packages.llama-index-readers-docling
- python314Packages.reflex-chakra

  :x: 70 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- alpaca
- contact
- das
- deeptools
- heretic (python314Packages.heretic-llm)
- meshtastic
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.cltk
- python313Packages.codecarbon
- python313Packages.corner
- python313Packages.experiment-utilities
- python313Packages.fastai
- python313Packages.fireworks-ai
- python313Packages.heretic-llm
- python313Packages.hvplot
- python313Packages.intake
- python313Packages.iplotx
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.kserve
- python313Packages.langchain-fireworks
- python313Packages.lerobot
- python313Packages.lida
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-node-parser-docling
- python313Packages.meshtastic
- python313Packages.niaarm
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.plopp
- python313Packages.pymc
- python313Packages.pytorch-bench
- python313Packages.reflex
- python313Packages.scippneutron
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.torchrl
- python313Packages.viser
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.cltk
- python314Packages.codecarbon
- python314Packages.corner
- python314Packages.experiment-utilities
- python314Packages.fastai
- python314Packages.fireworks-ai
- python314Packages.hvplot
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.k-diffusion
- python314Packages.kokoro
- python314Packages.langchain-fireworks
- python314Packages.lida
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-node-parser-docling
- python314Packages.meshtastic
- python314Packages.niaarm
- python314Packages.plopp
- python314Packages.pytorch-bench
- python314Packages.reflex
- python314Packages.scippneutron
- python314Packages.textacy
- python314Packages.textnets
- python314Packages.viser
- sasview

  :white_check_mark: 148 packages built:

- apkleaks
- cve-bin-tool
- flatten-references-graph
- hp2p
- jadx
- libretranslate (python314Packages.libretranslate)
- multiqc
- newelle
- prowler
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.bumps
- python313Packages.catboost
- python313Packages.compressai
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.energyflow
- python313Packages.explorerscript
- python313Packages.igraph
- python313Packages.itables
- python313Packages.kmapper
- python313Packages.leidenalg
- python313Packages.libretranslate
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.neurokit2
- python313Packages.optuna
- python313Packages.plotly
- python313Packages.prometheus-fastapi-instrumentator
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pymoo
- python313Packages.sasmodels
- python313Packages.scikit-tda
- python313Packages.skrl
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.sphinx-gallery
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.translatehtml
- vllm (python313Packages.vllm)
- python313Packages.wandb
- python313Packages.whisperx
- python314Packages.amd-quark
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.bumps
- python314Packages.catboost
- python314Packages.compressai
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.explorerscript
- python314Packages.igraph
- python314Packages.itables
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.llama-index
- python314Packages.llama-index-cli
- python314Packages.llama-index-core
- python314Packages.llama-index-embeddings-google-genai
- python314Packages.llama-index-embeddings-ollama
- python314Packages.llama-index-embeddings-openai
- python314Packages.llama-index-embeddings-openai-like
- python314Packages.llama-index-graph-stores-neo4j
- python314Packages.llama-index-graph-stores-neptune
- python314Packages.llama-index-legacy
- python314Packages.llama-index-llms-ollama
- python314Packages.llama-index-llms-openai
- python314Packages.llama-index-llms-openai-like
- python314Packages.llama-index-readers-database
- python314Packages.llama-index-readers-file
- python314Packages.llama-index-readers-json
- python314Packages.llama-index-readers-s3
- python314Packages.llama-index-readers-twitter
- python314Packages.llama-index-readers-txtai
- python314Packages.llama-index-readers-weather
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.llama-index-vector-stores-google
- python314Packages.llama-index-vector-stores-milvus
- python314Packages.llama-index-vector-stores-postgres
- python314Packages.llama-index-vector-stores-qdrant
- python314Packages.neurokit2
- python314Packages.optuna
- python314Packages.plotly
- python314Packages.prometheus-fastapi-instrumentator
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pymoo
- python314Packages.sasmodels
- python314Packages.scikit-tda
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.spacy
- python314Packages.spacy-curated-transformers
- python314Packages.spacy-loggers
- python314Packages.spacy-lookups-data
- python314Packages.spacy-transformers
- sphinx-gallery (python314Packages.sphinx-gallery)
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.translatehtml
- python314Packages.wandb
- whisperx (python314Packages.whisperx)
- quark-engine
- rocmPackages.hipsparselt
- rocmPackages.rocshmem
- skytemple
- sptk
- strictdoc
- theharvester
- whisper-ctranslate2

---

Error logs: `x86_64-linux`

das
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built divideandscan-1.0.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/divideandscan-1.0.3...OK
Repacking wheel as ./divideandscan-1.0.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for divideandscan-1.0.3-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.0.0 not satisfied by version 3.0.4</pre>

deeptools
<pre>E           AssertionError: Error: Image files did not match.
E               RMS Value: 15.819581312060343
E               Expected:
E                 /build/source/deeptools/test/test_plotCoverage/plotCoverage_default.png
E               Actual:
E                 /build/deeptools_testfile_y7w9_l30.png
E               Difference:
E                 /build/deeptools_testfile_y7w9_l30-failed-diff.png
E               Tolerance:
E                 13
E           assert &#x27;Error: Image files did not match.\n  RMS Value: 15.819581312060343\n  Expected:  \n    /build/source/deeptools/test/t...ls_testfile_y7w9_l30.png\n  Difference:\n    /build/deeptools_testfile_y7w9_l30-failed-diff.png\n  Tolerance: \n    13&#x27; is None

deeptools/test/test_plotCoverage.py:28: AssertionError
----------------------------- Captured stdout call -----------------------------
sample  mean    std     min     25%     50%     75%     max
test1.bam       4.90    5.63    0       0.0     3.0     8.0     25
test2.bam       6.56    6.63    0       0.0     5.0     11.0    25
=========================== short test summary info ============================
FAILED deeptools/test/test_plotCoverage.py::test_plotCoverage_default - AssertionError: Error: Image files did not match.
======================== 1 failed, 71 passed in 24.82s =========================</pre>

heretic
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built heretic_llm-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/heretic_llm-1.2.0...OK
Repacking wheel as ./heretic_llm-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heretic_llm-1.2.0-py3-none-any.whl
  - rich~=14.1 not satisfied by version 15.0.0</pre>

python313Packages.fireworks-ai
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fireworks_ai-1.2.0a71-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fireworks_ai-1.2.0a71-py3-none-any.whl
  - pydantic&lt;2.13,&gt;=1.9.0 not satisfied by version 2.13.4</pre>

python313Packages.iplotx
<pre>            norm: An optional matplotlib Normalize instance. If None, the values are normalized.
            internal: An optional DataFrame, required if &quot;values&quot; is a string.
        &quot;&quot;&quot;
        values = style[key]
        cmap = style[&quot;cmap&quot;]

&gt;       cmap = mpl.cm._ensure_cmap(cmap)
               ^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;

iplotx/utils/matplotlib.py:187: AttributeError
=========================== short test summary info ============================
FAILED tests/test_igraph_3d.py::test_undirected - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_igraph_3d.py::test_directed - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_matplotlib_utils.py::test_build_cmap_fun - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_networkx.py::test_simple_graph - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
FAILED tests/test_simple_tree_provider.py::test_edges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_simple_tree_provider.py::test_leafedges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_vertex.py::VertexCollectionCmapTest::test_init_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
============ 7 failed, 150 passed, 7 skipped, 9 deselected in 7.02s ============</pre>

python313Packages.lerobot
<pre>adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.5.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.5.1.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.5.1.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.5.1.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.5.1.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.5.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.5.1...OK
Repacking wheel as ./lerobot-0.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.5.1-py3-none-any.whl
  - setuptools&lt;81.0.0,&gt;=71.0.0 not satisfied by version 82.0.1</pre>

python313Packages.textnets
<pre> - Adding .pdm-build/textnets/_ext.pyx -&gt; textnets/_ext.pyx
 - Adding .pdm-build/textnets/_util.py -&gt; textnets/_util.py
 - Adding .pdm-build/textnets/config.py -&gt; textnets/config.py
 - Adding .pdm-build/textnets/corpus.py -&gt; textnets/corpus.py
 - Adding .pdm-build/textnets/examples.py -&gt; textnets/examples.py
 - Adding .pdm-build/textnets/network.py -&gt; textnets/network.py
 - Adding .pdm-build/textnets/viz.py -&gt; textnets/viz.py
 - Adding textnets-0.10.5.dist-info/RECORD -&gt; textnets-0.10.5.dist-info/RECORD
Successfully built textnets-0.10.5-cp313-cp313-manylinux_2_42_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/textnets-0.10.5...OK
Repacking wheel as ./textnets-0.10.5-cp313-cp313-manylinux_2_42_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textnets-0.10.5-cp313-cp313-manylinux_2_42_x86_64.whl
  - pandas&lt;3.0.0,&gt;=2.2.3 not satisfied by version 3.0.4</pre>

python313Packages.torchrl
<pre>adding &#x27;torchrl/weight_update/llm/__init__.py&#x27;
adding &#x27;torchrl/weight_update/llm/sglang_nccl.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_double_buffer.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_nccl.py&#x27;
adding &#x27;torchrl-0.13.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;torchrl-0.13.1.dist-info/METADATA&#x27;
adding &#x27;torchrl-0.13.1.dist-info/WHEEL&#x27;
adding &#x27;torchrl-0.13.1.dist-info/entry_points.txt&#x27;
adding &#x27;torchrl-0.13.1.dist-info/top_level.txt&#x27;
adding &#x27;torchrl-0.13.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built torchrl-0.13.1-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 24 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchrl-0.13.1-cp313-cp313-linux_x86_64.whl
  - hoptorch not installed</pre>

python313Packages.viser
<pre>[plugin vite:singlefile] Inlining: index-D1sHY9ME.js
[plugin vite:singlefile] Inlining: style-C4pysC46.css
[compress-html] Using zstd with 26.7 KiB gzipped WASM decoder
[compress-html] index.html: 5876.4 KiB -&gt; 2820.4 KiB
computing gzip size...
build/index.html  2,888.09 kB │ gzip: 2,186.14 kB
✓ built in 25.43s
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built viser-1.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 39 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
  - rich&lt;15.0.0,&gt;=13.3.3 not satisfied by version 15.0.0</pre>

python314Packages.iplotx
<pre>            norm: An optional matplotlib Normalize instance. If None, the values are normalized.
            internal: An optional DataFrame, required if &quot;values&quot; is a string.
        &quot;&quot;&quot;
        values = style[key]
        cmap = style[&quot;cmap&quot;]

&gt;       cmap = mpl.cm._ensure_cmap(cmap)
               ^^^^^^^^^^^^^^^^^^^
E       AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;

iplotx/utils/matplotlib.py:187: AttributeError
=========================== short test summary info ============================
FAILED tests/test_igraph_3d.py::test_undirected - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_igraph_3d.py::test_directed - AttributeError: &#x27;Vertex3DCollection&#x27; object has no attribute &#x27;_depthshade_m...
FAILED tests/test_matplotlib_utils.py::test_build_cmap_fun - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_networkx.py::test_simple_graph - matplotlib.testing.exceptions.ImageComparisonFailure: images not close (RMS...
FAILED tests/test_simple_tree_provider.py::test_edges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_simple_tree_provider.py::test_leafedges_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
FAILED tests/test_vertex.py::VertexCollectionCmapTest::test_init_cmap - AttributeError: module &#x27;matplotlib.cm&#x27; has no attribute &#x27;_ensure_cmap&#x27;
============ 7 failed, 150 passed, 7 skipped, 9 deselected in 5.18s ============</pre>

python314Packages.textnets
<pre> - Adding .pdm-build/textnets/_ext.pyx -&gt; textnets/_ext.pyx
 - Adding .pdm-build/textnets/_util.py -&gt; textnets/_util.py
 - Adding .pdm-build/textnets/config.py -&gt; textnets/config.py
 - Adding .pdm-build/textnets/corpus.py -&gt; textnets/corpus.py
 - Adding .pdm-build/textnets/examples.py -&gt; textnets/examples.py
 - Adding .pdm-build/textnets/network.py -&gt; textnets/network.py
 - Adding .pdm-build/textnets/viz.py -&gt; textnets/viz.py
 - Adding textnets-0.10.5.dist-info/RECORD -&gt; textnets-0.10.5.dist-info/RECORD
Successfully built textnets-0.10.5-cp314-cp314-manylinux_2_42_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/textnets-0.10.5...OK
Repacking wheel as ./textnets-0.10.5-cp314-cp314-manylinux_2_42_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for textnets-0.10.5-cp314-cp314-manylinux_2_42_x86_64.whl
  - pandas&lt;3.0.0,&gt;=2.2.3 not satisfied by version 3.0.4</pre>

python314Packages.viser
<pre>
[plugin vite:singlefile] Inlining: index-D1sHY9ME.js
[plugin vite:singlefile] Inlining: style-C4pysC46.css
[compress-html] Using zstd with 26.7 KiB gzipped WASM decoder
[compress-html] index.html: 5876.4 KiB -&gt; 2820.4 KiB
computing gzip size...
build/index.html  2,888.09 kB │ gzip: 2,186.14 kB
✓ built in 21.15s
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built viser-1.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
  - rich&lt;15.0.0,&gt;=13.3.3 not satisfied by version 15.0.0</pre>

sasview
<pre>    ^
  File &quot;/nix/store/j83caldc02xf7sirlshpigz3mqv7p0pd-python3.14-hatchling-1.30.1/lib/python3.14/site-packages/hatchling/build.py&quot;, line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=[&quot;standard&quot;])))
                            ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j83caldc02xf7sirlshpigz3mqv7p0pd-python3.14-hatchling-1.30.1/lib/python3.14/site-packages/hatchling/builders/plugin/interface.py&quot;, line 157, in build
    artifact = version_api[version](directory, **build_data)
  File &quot;/nix/store/j83caldc02xf7sirlshpigz3mqv7p0pd-python3.14-hatchling-1.30.1/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 521, in build_standard
    record = archive.add_file(included_file)
  File &quot;/nix/store/j83caldc02xf7sirlshpigz3mqv7p0pd-python3.14-hatchling-1.30.1/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 131, in add_file
    with open(included_file.path, &quot;rb&quot;) as in_file, self.zf.open(zip_info, &quot;w&quot;) as out_file:
                                                    ~~~~~~~~~~~~^^^^^^^^^^^^^^^
  File &quot;/nix/store/j83caldc02xf7sirlshpigz3mqv7p0pd-python3.14-hatchling-1.30.1/lib/python3.14/site-packages/hatchling/builders/wheel.py&quot;, line 78, in open
    raise ValueError(message)
ValueError: A second file is being added to the wheel archive at the same path: `sas/example_data/README.txt`.

The most likely cause of this is an entry in the `tool.hatch.build.targets.wheel.force-include` table. See: https://hatch.pypa.io/1.8/config/build/#forced-inclusion

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
