From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duckdb: disable test that fails due to a race condition
Date: Sun, 05 Oct 2025 21:19:36 +0000
Message-ID: <448914.c3369337950@nixpkgs.nixlore.dev>
In-Reply-To: <448914@nixpkgs.nixlore.dev>
References: <448914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448914#issuecomment-3369337950
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448914`
Commit: `3ded890822fb602ceac6a7959f006c508a6009fa`

---
### `aarch64-darwin`

  :x: 126 packages failed to build:

- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- harlequin
- harlequin.dist
- piper-tts
- piper-tts.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.great-tables
- python312Packages.great-tables.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.llama-index
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.pandantic
- python312Packages.pandantic.dist
- python312Packages.pandas-stubs
- python312Packages.pandas-stubs.dist
- python312Packages.pandera
- python312Packages.pandera.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.shiny
- python312Packages.shiny.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.great-tables
- python313Packages.great-tables.dist
- python313Packages.llama-index
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shiny
- python313Packages.shiny.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- theharvester
- theharvester.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

  :white_check_mark: 442 packages built:

- acquire (python313Packages.acquire)
- acquire.dist (python313Packages.acquire.dist)
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- apkleaks
- apkleaks.dist
- azure-cli-extensions.rdbms-connect
- azure-cli-extensions.rdbms-connect.dist
- checkov
- checkov.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- jadx
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- multiqc
- multiqc.dist
- mycli
- mycli.dist
- pianotrans
- pianotrans.dist
- prowler
- prowler.dist
- py-wacz (python313Packages.wacz)
- py-wacz.dist (python313Packages.wacz.dist)
- python312Packages.altair
- python312Packages.altair.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.backtesting
- python312Packages.backtesting.dist
- python312Packages.bokeh
- python312Packages.bokeh.dist
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.coiled
- python312Packages.coiled.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.duckdb
- python312Packages.duckdb-engine
- python312Packages.duckdb-engine.dist
- python312Packages.duckdb.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.flow-record
- python312Packages.flow-record.dist
- python312Packages.formulaic
- python312Packages.formulaic.dist
- python312Packages.frictionless
- python312Packages.frictionless.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.holoviews
- python312Packages.holoviews.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.ibis-framework
- python312Packages.ibis-framework.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.jupysql
- python312Packages.jupysql.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.lancedb
- python312Packages.lancedb.dist
- python312Packages.langchain-community
- python312Packages.langchain-community.dist
- python312Packages.langchain-experimental
- python312Packages.langchain-experimental.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.lifelines
- python312Packages.lifelines.dist
- python312Packages.linearmodels
- python312Packages.linearmodels.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-milvus
- python312Packages.llama-index-vector-stores-milvus.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.narwhals
- python312Packages.narwhals.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.panel
- python312Packages.panel.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.pylance
- python312Packages.pylance.dist
- python312Packages.pyreadstat
- python312Packages.pyreadstat.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.skops
- python312Packages.skops.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.sqlframe
- python312Packages.sqlframe.dist
- python312Packages.sqlglot
- python312Packages.sqlglot.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.vega
- python312Packages.vega.dist
- python312Packages.wacz
- python312Packages.wacz.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python313Packages.altair
- python313Packages.altair.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.backtesting
- python313Packages.backtesting.dist
- python313Packages.bokeh
- python313Packages.bokeh.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.coiled
- python313Packages.coiled.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dissect
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.dissect-target
- python313Packages.dissect-target.dist
- python313Packages.dissect.dist
- python313Packages.duckdb
- python313Packages.duckdb-engine
- python313Packages.duckdb-engine.dist
- python313Packages.duckdb.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.flow-record
- python313Packages.flow-record.dist
- python313Packages.formulaic
- python313Packages.formulaic.dist
- python313Packages.frictionless
- python313Packages.frictionless.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.holoviews
- python313Packages.holoviews.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.jupysql
- python313Packages.jupysql.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-community
- python313Packages.langchain-community.dist
- python313Packages.langchain-experimental
- python313Packages.langchain-experimental.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lifelines
- python313Packages.lifelines.dist
- python313Packages.linearmodels
- python313Packages.linearmodels.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.narwhals
- python313Packages.narwhals.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.panel
- python313Packages.panel.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pyreadstat
- python313Packages.pyreadstat.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.sqlframe
- python313Packages.sqlframe.dist
- python313Packages.sqlglot
- python313Packages.sqlglot.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- quark-engine
- quark-engine.dist
- tocpdf
- tocpdf.dist
- unstructured-api

---

Error logs: `aarch64-darwin`

python312Packages.explorerscript
<pre>        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running egg_info
creating explorerscript.egg-info
writing explorerscript.egg-info/PKG-INFO
writing dependency_links to explorerscript.egg-info/dependency_links.txt
writing entry points to explorerscript.egg-info/entry_points.txt
writing requirements to explorerscript.egg-info/requires.txt
writing top-level names to explorerscript.egg-info/top_level.txt
writing manifest file &#x27;explorerscript.egg-info/SOURCES.txt&#x27;
reading manifest file &#x27;explorerscript.egg-info/SOURCES.txt&#x27;
reading manifest template &#x27;MANIFEST.in&#x27;
adding license file &#x27;LICENSE&#x27;
writing manifest file &#x27;explorerscript.egg-info/SOURCES.txt&#x27;

ERROR Missing dependencies:
	pybind11&lt;2.14,&gt;=2.13.6</pre>

python312Packages.holistic-trace-analysis
<pre>
  See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_config.py::HtaConfigTestCase::test_constructor_no_config_file - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_constructor_one_config_file - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_config_all - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_config_default_values - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_config_file_paths - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_config_multiple_levels - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_config_one_level - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_default_paths - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_env_options - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_config.py::HtaConfigTestCase::test_get_test_data_path - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/test_config.json&#x27;
FAILED tests/test_critical_path_analysis.py::CriticalPathAnalysisTestCase::test_critical_path_breakdown_and_save_restore - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/my_saved_cp_graph/trace_data.csv&#x27;
FAILED tests/test_symbol_table.py::TraceSymbolTableTestCase::test_add_symbols_multi_processing - EOFError
FAILED tests/test_symbol_table.py::TraceSymbolTableTestCase::test_query_symbols_multi_processes - EOFError
FAILED tests/test_symbol_table.py::TraceSymbolTableTestCase::test_symbol_pattern_match - EOFError
===== 14 failed, 133 passed, 9 skipped, 144 warnings in 411.74s (0:06:51) ======</pre>

python312Packages.optuna
<pre>FAILED tests/trial_tests/test_trial.py::test_suggest_int_range[range_config1-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/trial_tests/test_trial.py::test_suggest_discrete_uniform_range[range_config0-grpc_rdb] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/trial_tests/test_trial.py::test_suggest_discrete_uniform_range[range_config0-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/trial_tests/test_trial.py::test_suggest_discrete_uniform_range[range_config1-grpc_rdb] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/trial_tests/test_trial.py::test_suggest_discrete_uniform_range[range_config1-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-inmemory] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-sqlite] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-cached_sqlite] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-journal] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-journal_redis] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-grpc_rdb] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[None-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-inmemory] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-sqlite] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-cached_sqlite] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-journal] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-journal_redis] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-grpc_rdb] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
FAILED tests/storages_tests/test_grpc.py::test_set_and_get_trial_state_values[values1-grpc_journal_file] - PermissionError: [Errno 13] Permission denied: &#x27;/tmp/optuna_find_free_port.lock&#x27;
= 367 failed, 4216 passed, 128 skipped, 1 xpassed, 30 warnings in 248.22s (0:04:08) =</pre>

python312Packages.sasmodels
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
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

Traceback (most recent call last):
  File &quot;/nix/store/alwr0vjixb2k7pni18zicnkwkfv9m0dc-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python313Packages.sasmodels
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

Traceback (most recent call last):
  File &quot;/nix/store/r6nfsg4x0j0vjlrjmy9zvblyf8p5v2yb-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>
