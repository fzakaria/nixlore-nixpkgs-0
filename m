From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] python3Packages.nbconvert: 7.16.6 -> 7.17.1
Date: Sun, 26 Apr 2026 00:45:04 +0000
Message-ID: <513080.c4320923909@nixpkgs.nixlore.dev>
In-Reply-To: <513080@nixpkgs.nixlore.dev>
References: <513080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513080#issuecomment-4320923909
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513080`
Commit: `dffadd784fdb587447506beee6be204d2bd97ba2`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- rstudio
- rstudioWrapper
- spyder
- spyder.dist

  :x: 15 packages failed to build:

- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- wolfram-notebook

  :white_check_mark: 691 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- ihaskell
- jupyter
- jupyter-all
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nbqa
- nbqa.dist
- newelle
- open-webui
- open-webui.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.aligator
- python312Packages.aligator.doc
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.augmax
- python312Packages.augmax.dist
- python312Packages.batchspawner
- python312Packages.batchspawner.dist
- python312Packages.bayesian-optimization
- python312Packages.bayesian-optimization.dist
- python312Packages.bqplot
- python312Packages.bqplot.dist
- python312Packages.bqscales
- python312Packages.bqscales.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.compressed-tensors
- python312Packages.compressed-tensors.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.crocoddyl
- python312Packages.crocoddyl.doc
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.dockerspawner
- python312Packages.dockerspawner.dist
- python312Packages.einops
- python312Packages.einops.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.euporie
- python312Packages.euporie.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.folium
- python312Packages.folium.dist
- python312Packages.guidance
- python312Packages.guidance-stitch
- python312Packages.guidance-stitch.dist
- python312Packages.guidance.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python312Packages.hyper-connections
- python312Packages.hyper-connections.dist
- python312Packages.ipydatagrid
- python312Packages.ipydatagrid.dist
- python312Packages.ipylab
- python312Packages.ipylab.dist
- python312Packages.ipytablewidgets
- python312Packages.ipytablewidgets.dist
- python312Packages.jupysql
- python312Packages.jupysql-plugin
- python312Packages.jupysql-plugin.dist
- python312Packages.jupysql.dist
- python312Packages.jupyter
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-contrib-core
- python312Packages.jupyter-contrib-core.dist
- python312Packages.jupyter-lsp
- python312Packages.jupyter-lsp.dist
- python312Packages.jupyter-nbextensions-configurator
- python312Packages.jupyter-nbextensions-configurator.dist
- python312Packages.jupyter-server
- python312Packages.jupyter-server-fileid
- python312Packages.jupyter-server-fileid.dist
- python312Packages.jupyter-server-mathjax
- python312Packages.jupyter-server-mathjax.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.jupyter-server.dist
- python312Packages.jupyter-sphinx
- python312Packages.jupyter-sphinx.dist
- python312Packages.jupyter.dist
- python312Packages.jupyterhub
- python312Packages.jupyterhub-ldapauthenticator
- python312Packages.jupyterhub-ldapauthenticator.dist
- python312Packages.jupyterhub-systemdspawner
- python312Packages.jupyterhub-systemdspawner.dist
- python312Packages.jupyterhub-tmpauthenticator
- python312Packages.jupyterhub-tmpauthenticator.dist
- python312Packages.jupyterhub.dist
- python312Packages.jupyterlab
- python312Packages.jupyterlab-execute-time
- python312Packages.jupyterlab-execute-time.dist
- python312Packages.jupyterlab-git
- python312Packages.jupyterlab-git.dist
- python312Packages.jupyterlab-lsp
- python312Packages.jupyterlab-lsp.dist
- python312Packages.jupyterlab-server
- python312Packages.jupyterlab-server.dist
- python312Packages.jupyterlab-vim
- python312Packages.jupyterlab-vim.dist
- python312Packages.jupyterlab.dist
- python312Packages.jupytext
- python312Packages.jupytext.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.labelbox
- python312Packages.labelbox.dist
- python312Packages.layoutparser
- python312Packages.layoutparser.dist
- python312Packages.livelossplot
- python312Packages.livelossplot.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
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
- python312Packages.llama-index-node-parser-docling
- python312Packages.llama-index-node-parser-docling.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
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
- python312Packages.llama-index-vector-stores-postgres
- python312Packages.llama-index-vector-stores-postgres.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.local-attention
- python312Packages.local-attention.dist
- python312Packages.memestra
- python312Packages.memestra.dist
- python312Packages.mim-solvers
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.msticpy
- python312Packages.msticpy.dist
- python312Packages.nbclassic
- python312Packages.nbclassic.dist
- python312Packages.nbconflux
- python312Packages.nbconflux.dist
- python312Packages.nbconvert
- python312Packages.nbconvert.dist
- python312Packages.nbdime
- python312Packages.nbdime.dist
- python312Packages.nbexec
- python312Packages.nbexec.dist
- python312Packages.nbsmoke
- python312Packages.nbsmoke.dist
- python312Packages.nbsphinx
- python312Packages.nbsphinx.dist
- python312Packages.nglview
- python312Packages.nglview.dist
- python312Packages.nikola
- python312Packages.nikola.dist
- python312Packages.nix-kernel
- python312Packages.nix-kernel.dist
- python312Packages.notebook
- python312Packages.notebook-shim
- python312Packages.notebook-shim.dist
- python312Packages.notebook.dist
- python312Packages.notedown
- python312Packages.notedown.dist
- python312Packages.oauthenticator
- python312Packages.oauthenticator.dist
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.osmnx
- python312Packages.osmnx.dist
- python312Packages.pdfplumber
- python312Packages.pdfplumber.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.ploomber-extension
- python312Packages.ploomber-extension.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.pweave
- python312Packages.pweave.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydeck
- python312Packages.pydeck.dist
- python312Packages.pyls-memestra
- python312Packages.pyls-memestra.dist
- python312Packages.pymoo
- python312Packages.pymoo.dist
- python312Packages.pytest-notebook
- python312Packages.pytest-notebook.dist
- python312Packages.pythreejs
- python312Packages.pythreejs.dist
- python312Packages.qcengine
- python312Packages.qcengine.dist
- python312Packages.qgrid
- python312Packages.qgrid.dist
- python312Packages.rotary-embedding-torch
- python312Packages.rotary-embedding-torch.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.simple-dftd3
- python312Packages.simple-dftd3.dist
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
- python312Packages.spsdk
- python312Packages.spsdk.dist
- python312Packages.st-pages
- python312Packages.st-pages.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.streamlit
- python312Packages.streamlit.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.thinc
- python312Packages.thinc.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchio
- python312Packages.torchio.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unidic
- python312Packages.unidic.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-api-tools
- python312Packages.unstructured-api-tools.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python312Packages.vega
- python312Packages.vega.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.wasabi
- python312Packages.wasabi.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python312Packages.weasel
- python312Packages.weasel.dist
- python312Packages.x-transformers
- python312Packages.x-transformers.dist
- python312Packages.xarray-einstats
- python312Packages.xarray-einstats.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.aligator
- python313Packages.aligator.doc
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.batchspawner
- python313Packages.batchspawner.dist
- python313Packages.bayesian-optimization
- python313Packages.bayesian-optimization.dist
- python313Packages.bqplot
- python313Packages.bqplot.dist
- python313Packages.bqscales
- python313Packages.bqscales.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.crocoddyl
- python313Packages.crocoddyl.doc
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dockerspawner
- python313Packages.dockerspawner.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.euporie
- python313Packages.euporie.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.folium
- python313Packages.folium.dist
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.guidance-stitch.dist
- python313Packages.guidance.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.ipydatagrid
- python313Packages.ipydatagrid.dist
- python313Packages.ipylab
- python313Packages.ipylab.dist
- python313Packages.ipytablewidgets
- python313Packages.ipytablewidgets.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.jupyter
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-contrib-core
- python313Packages.jupyter-contrib-core.dist
- python313Packages.jupyter-lsp
- python313Packages.jupyter-lsp.dist
- python313Packages.jupyter-nbextensions-configurator
- python313Packages.jupyter-nbextensions-configurator.dist
- python313Packages.jupyter-server
- python313Packages.jupyter-server-fileid
- python313Packages.jupyter-server-fileid.dist
- python313Packages.jupyter-server-mathjax
- python313Packages.jupyter-server-mathjax.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-server.dist
- python313Packages.jupyter-sphinx
- python313Packages.jupyter-sphinx.dist
- python313Packages.jupyter-themes
- python313Packages.jupyter-themes.dist
- python313Packages.jupyter.dist
- python313Packages.jupyterhub
- python313Packages.jupyterhub-ldapauthenticator
- python313Packages.jupyterhub-ldapauthenticator.dist
- python313Packages.jupyterhub-systemdspawner
- python313Packages.jupyterhub-systemdspawner.dist
- python313Packages.jupyterhub-tmpauthenticator
- python313Packages.jupyterhub-tmpauthenticator.dist
- python313Packages.jupyterhub.dist
- python313Packages.jupyterlab
- python313Packages.jupyterlab-execute-time
- python313Packages.jupyterlab-execute-time.dist
- python313Packages.jupyterlab-git
- python313Packages.jupyterlab-git.dist
- python313Packages.jupyterlab-lsp
- python313Packages.jupyterlab-lsp.dist
- python313Packages.jupyterlab-server
- python313Packages.jupyterlab-server.dist
- python313Packages.jupyterlab-vim
- python313Packages.jupyterlab-vim.dist
- python313Packages.jupyterlab.dist
- python313Packages.jupytext
- python313Packages.jupytext.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.labelbox
- python313Packages.labelbox.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.livelossplot
- python313Packages.livelossplot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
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
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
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
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.memestra
- python313Packages.memestra.dist
- python313Packages.mim-solvers
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.msticpy
- python313Packages.msticpy.dist
- python313Packages.nbclassic
- python313Packages.nbclassic.dist
- python313Packages.nbconflux
- python313Packages.nbconflux.dist
- python313Packages.nbconvert
- python313Packages.nbconvert.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
- python313Packages.nbexec
- python313Packages.nbexec.dist
- python313Packages.nbsmoke
- python313Packages.nbsmoke.dist
- python313Packages.nbsphinx
- python313Packages.nbsphinx.dist
- python313Packages.nglview
- python313Packages.nglview.dist
- python313Packages.nikola
- python313Packages.nikola.dist
- python313Packages.nix-kernel
- python313Packages.nix-kernel.dist
- python313Packages.notebook
- python313Packages.notebook-shim
- python313Packages.notebook-shim.dist
- python313Packages.notebook.dist
- python313Packages.notedown
- python313Packages.notedown.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.osmnx
- python313Packages.osmnx.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.ploomber-extension
- python313Packages.ploomber-extension.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pweave
- python313Packages.pweave.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydeck
- python313Packages.pydeck.dist
- python313Packages.pyls-memestra
- python313Packages.pyls-memestra.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist
- python313Packages.qgrid
- python313Packages.qgrid.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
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
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- streamlit (python313Packages.streamlit)
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.thinc
- python313Packages.thinc.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.unidic
- python313Packages.unidic.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-api-tools
- python313Packages.unstructured-api-tools.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.wasabi
- python313Packages.wasabi.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python313Packages.weasel
- python313Packages.weasel.dist
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- quarto
- rstudio-server
- rstudioServerWrapper
- sage
- sageWithDoc
- tocpdf
- tocpdf.dist
- tts
- tts.dist
- unstructured-api
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.ax-platform
<pre>adding &#x27;website/static/img/database-solid.svg&#x27;
adding &#x27;website/static/img/dice-solid.svg&#x27;
adding &#x27;website/static/img/favicon.png&#x27;
adding &#x27;website/static/img/meta_opensource_logo_negative.svg&#x27;
adding &#x27;website/static/img/oss_logo.png&#x27;
adding &#x27;website/static/img/th-large-solid.svg&#x27;
adding &#x27;website/static/img/favicon/favicon.ico&#x27;
adding &#x27;website/static/js/plotUtils.js&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/METADATA&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/WHEEL&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/top_level.txt&#x27;
adding &#x27;ax_platform-1.2.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ax_platform-1.2.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ax_platform-1.2.0-py3-none-any.whl
  - botorch&lt;0.16.1dev9999,&gt;=0.16.0 not satisfied by version 0.16.1</pre>

python312Packages.jupyter-book
<pre>ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_build.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_clean.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_build.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_clean.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_build.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_clean.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
============================== 48 errors in 3.94s ==============================</pre>

python312Packages.lerobot
<pre>adding &#x27;lerobot/utils/utils.py&#x27;
adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.4.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.4.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.4.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.4.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.4.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.4.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.4.0...OK
Repacking wheel as ./lerobot-0.4.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.4.0-py3-none-any.whl
  - wandb&lt;0.22.0,&gt;=0.20.0 not satisfied by version 0.25.0</pre>

python312Packages.torchrl
<pre>SKIPPED [1] test/test_trainer.py:725: torchsnapshot not found
SKIPPED [1] test/test_trainer.py:1021: torchsnapshot not found
SKIPPED [4] test/test_transforms.py:1567: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1634: Testing R3M on cuda only
SKIPPED [8] test/test_transforms.py:1670: Testing R3M on cuda only
SKIPPED [2] test/test_transforms.py:1719: Testing R3M on cuda only
SKIPPED [1] test/test_transforms.py:1771: no dm_control detected
SKIPPED [2] test/test_transforms.py:8938: Testing VIP on cuda only
SKIPPED [4] test/test_transforms.py:8974: Testing VIP on cuda only
SKIPPED [1] test/test_transforms.py:9071: Testing VIP on cuda only
SKIPPED [8] test/test_transforms.py:9161: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9208: Testing VIP on cuda only
SKIPPED [2] test/test_transforms.py:9392: VC1 should run on cuda
SKIPPED [2] test/test_transforms.py:9471: VC1 should run on cuda
SKIPPED [1] test/test_transforms.py:9792: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10176: Nested spawned multiprocessed is currently failing in python 3.11. See https://github.com/python/cpython/pull/108568 for info and fix.
SKIPPED [1] test/test_transforms.py:10831: no cuda device found
SKIPPED [1] test/test_transforms.py:11507: no dm_control detected
FAILED test/test_transforms.py::TestVecNorm::test_vecnorm_parallel_auto[5] - assert tensor([54.]) == ((5 * 11) + 2)
= 1 failed, 20927 passed, 3055 skipped, 2450 deselected, 82708 warnings in 1774.05s (0:29:34) =</pre>

python313Packages.jupyter-book
<pre>ERROR tests/test_clean.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_build.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_clean.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_config.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_sphinx_jupyterbook_latex.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_tocdirective.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
ERROR tests/test_utils.py - DeprecationWarning: &#x27;BaseCommand&#x27; is deprecated and will be removed in Clic...
============================== 48 errors in 3.79s ==============================</pre>
