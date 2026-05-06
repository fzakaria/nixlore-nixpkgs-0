From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-server: disable flaky test_cull_connected globally
Date: Wed, 06 May 2026 12:51:24 +0000
Message-ID: <517142.c4388156195@nixpkgs.nixlore.dev>
In-Reply-To: <517142@nixpkgs.nixlore.dev>
References: <517142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517142#issuecomment-4388156195
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517142`
Commit: `dabf6fbec06fe3a61e40d287d46ea871d63922ba`

---
### `x86_64-linux`

  :x: 35 packages failed to build:

- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.jupyterlab-execute-time
- python313Packages.jupyterlab-execute-time.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.pytest-notebook
- python313Packages.pytest-notebook.dist
- python313Packages.spsdk
- python313Packages.spsdk.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.hyper-connections
- python314Packages.hyper-connections.dist
- python314Packages.jupyterlab-execute-time
- python314Packages.jupyterlab-execute-time.dist
- python314Packages.local-attention
- python314Packages.local-attention.dist
- python314Packages.pytest-notebook
- python314Packages.pytest-notebook.dist
- python314Packages.simple-dftd3
- python314Packages.simple-dftd3.dist
- python314Packages.spsdk
- python314Packages.spsdk.dist
- wolfram-notebook

  :white_check_mark: 455 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- ihaskell
- jupyter
- jupyter-all
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- mlflow-server
- mlflow-server.dist
- nbqa
- nbqa.dist
- open-webui
- open-webui.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.amd-aiter
- python313Packages.amd-aiter.dist
- python313Packages.ansible-kernel
- python313Packages.ansible-kernel.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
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
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.corner
- python313Packages.corner.dist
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
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.extra-streamlit-components
- python313Packages.extra-streamlit-components.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.guidance
- python313Packages.guidance-stitch
- python313Packages.guidance-stitch.dist
- python313Packages.guidance.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.ipycanvas
- python313Packages.ipycanvas.dist
- python313Packages.ipydatagrid
- python313Packages.ipydatagrid.dist
- python313Packages.ipylab
- python313Packages.ipylab.dist
- python313Packages.ipympl
- python313Packages.ipympl.dist
- python313Packages.ipytablewidgets
- python313Packages.ipytablewidgets.dist
- python313Packages.jupysql
- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.jupysql.dist
- python313Packages.jupyter
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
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
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mpltoolbox
- python313Packages.mpltoolbox.dist
- python313Packages.nbclassic
- python313Packages.nbclassic.dist
- python313Packages.nbdime
- python313Packages.nbdime.dist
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
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydeck
- python313Packages.pydeck.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pymoo
- python313Packages.pymoo.dist
- python313Packages.pythreejs
- python313Packages.pythreejs.dist
- python313Packages.qcengine
- python313Packages.qcengine.dist
- python313Packages.qgrid
- python313Packages.qgrid.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.simple-dftd3
- python313Packages.simple-dftd3.dist
- python313Packages.skops
- python313Packages.skops.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.st-pages
- python313Packages.st-pages.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- streamlit (python313Packages.streamlit)
- python313Packages.streamlit-avatar
- python313Packages.streamlit-avatar.dist
- python313Packages.streamlit-card
- python313Packages.streamlit-card.dist
- python313Packages.streamlit-echarts
- python313Packages.streamlit-echarts.dist
- python313Packages.streamlit-folium
- python313Packages.streamlit-folium.dist
- python313Packages.streamlit-kpi-card
- python313Packages.streamlit-kpi-card.dist
- python313Packages.streamlit-notify
- python313Packages.streamlit-notify.dist
- streamlit.dist (python313Packages.streamlit.dist)
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unsloth
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.vega
- python313Packages.vega.dist
- python313Packages.vegafusion
- python313Packages.vegafusion.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.xformers
- python313Packages.xformers.dist
- python314Packages.amd-aiter
- python314Packages.amd-aiter.dist
- python314Packages.ansible-kernel
- python314Packages.ansible-kernel.dist
- python314Packages.augmax
- python314Packages.augmax.dist
- python314Packages.ax-platform
- python314Packages.ax-platform.dist
- python314Packages.batchspawner
- python314Packages.batchspawner.dist
- python314Packages.bayesian-optimization
- python314Packages.bayesian-optimization.dist
- python314Packages.bqplot
- python314Packages.bqplot.dist
- python314Packages.bqscales
- python314Packages.bqscales.dist
- python314Packages.compressai
- python314Packages.compressai.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.dockerspawner
- python314Packages.dockerspawner.dist
- python314Packages.einops
- python314Packages.einops.dist
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.experiment-utilities
- python314Packages.experiment-utilities.dist
- python314Packages.extra-streamlit-components
- python314Packages.extra-streamlit-components.dist
- python314Packages.guidance
- python314Packages.guidance-stitch
- python314Packages.guidance-stitch.dist
- python314Packages.guidance.dist
- python314Packages.ipycanvas
- python314Packages.ipycanvas.dist
- python314Packages.ipydatagrid
- python314Packages.ipydatagrid.dist
- python314Packages.ipylab
- python314Packages.ipylab.dist
- python314Packages.ipympl
- python314Packages.ipympl.dist
- python314Packages.ipytablewidgets
- python314Packages.ipytablewidgets.dist
- python314Packages.jupysql
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.jupysql.dist
- python314Packages.jupyter
- python314Packages.jupyter-book
- python314Packages.jupyter-book.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-contrib-core
- python314Packages.jupyter-contrib-core.dist
- python314Packages.jupyter-lsp
- python314Packages.jupyter-lsp.dist
- python314Packages.jupyter-nbextensions-configurator
- python314Packages.jupyter-nbextensions-configurator.dist
- python314Packages.jupyter-server
- python314Packages.jupyter-server-fileid
- python314Packages.jupyter-server-fileid.dist
- python314Packages.jupyter-server-mathjax
- python314Packages.jupyter-server-mathjax.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-server.dist
- python314Packages.jupyter.dist
- python314Packages.jupyterhub
- python314Packages.jupyterhub-ldapauthenticator
- python314Packages.jupyterhub-ldapauthenticator.dist
- python314Packages.jupyterhub-systemdspawner
- python314Packages.jupyterhub-systemdspawner.dist
- python314Packages.jupyterhub-tmpauthenticator
- python314Packages.jupyterhub-tmpauthenticator.dist
- python314Packages.jupyterhub.dist
- python314Packages.jupyterlab
- python314Packages.jupyterlab-git
- python314Packages.jupyterlab-git.dist
- python314Packages.jupyterlab-lsp
- python314Packages.jupyterlab-lsp.dist
- python314Packages.jupyterlab-server
- python314Packages.jupyterlab-server.dist
- python314Packages.jupyterlab-vim
- python314Packages.jupyterlab-vim.dist
- python314Packages.jupyterlab.dist
- python314Packages.jupytext
- python314Packages.jupytext.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.layoutparser
- python314Packages.layoutparser.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.mkdocs-jupyter
- python314Packages.mkdocs-jupyter.dist
- python314Packages.mlflow
- python314Packages.mlflow.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.mpltoolbox
- python314Packages.mpltoolbox.dist
- python314Packages.nbclassic
- python314Packages.nbclassic.dist
- python314Packages.nbdime
- python314Packages.nbdime.dist
- python314Packages.nglview
- python314Packages.nglview.dist
- python314Packages.nikola
- python314Packages.nikola.dist
- python314Packages.nix-kernel
- python314Packages.nix-kernel.dist
- python314Packages.notebook
- python314Packages.notebook-shim
- python314Packages.notebook-shim.dist
- python314Packages.notebook.dist
- python314Packages.notedown
- python314Packages.notedown.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.optuna-dashboard
- python314Packages.optuna-dashboard.dist
- python314Packages.pdfplumber
- python314Packages.pdfplumber.dist
- python314Packages.plopp
- python314Packages.plopp.dist
- python314Packages.pocket-tts
- python314Packages.pocket-tts.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pydeck
- python314Packages.pydeck.dist
- python314Packages.pymoo
- python314Packages.pymoo.dist
- python314Packages.pythreejs
- python314Packages.pythreejs.dist
- python314Packages.qcengine
- python314Packages.qcengine.dist
- python314Packages.qgrid
- python314Packages.qgrid.dist
- python314Packages.rotary-embedding-torch
- python314Packages.rotary-embedding-torch.dist
- python314Packages.sagemaker-mlflow
- python314Packages.sagemaker-mlflow.dist
- python314Packages.skops
- python314Packages.skops.dist
- python314Packages.st-pages
- python314Packages.st-pages.dist
- python314Packages.streamlit
- python314Packages.streamlit-avatar
- python314Packages.streamlit-avatar.dist
- python314Packages.streamlit-card
- python314Packages.streamlit-card.dist
- python314Packages.streamlit-echarts
- python314Packages.streamlit-echarts.dist
- python314Packages.streamlit-folium
- python314Packages.streamlit-folium.dist
- python314Packages.streamlit-kpi-card
- python314Packages.streamlit-kpi-card.dist
- python314Packages.streamlit-notify
- python314Packages.streamlit-notify.dist
- python314Packages.streamlit.dist
- python314Packages.torchio
- python314Packages.torchio.dist
- python314Packages.torchtitan
- python314Packages.torchtitan.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.vega
- python314Packages.vega.dist
- python314Packages.vegafusion
- python314Packages.vegafusion.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- python314Packages.x-transformers
- python314Packages.x-transformers.dist
- python314Packages.xarray-einstats
- python314Packages.xarray-einstats.dist
- python314Packages.xformers
- python314Packages.xformers.dist
- quarto
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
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

python313Packages.arviz-plots
<pre>FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
============ 72 failed, 540 passed, 4 skipped in 274.17s (0:04:34) =============</pre>

python313Packages.hyper-connections
<pre>&gt;       v = ViT(
            image_size = 256,
            patch_size = 32,
            num_classes = 1000,
            dim = 1024,
            depth = 6,
            heads = 16,
            mlp_dim = 2048,
            dropout = 0.1,
            emb_dropout = 0.1,
            num_residual_streams = 4,
            num_dynamic_alpha_proposals = num_dynamic_alpha_proposals
        )
E       TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;

tests/test_hyper_connections.py:219: TypeError
=========================== short test summary info ============================
FAILED tests/test_hyper_connections.py::test_mhc_vit[1] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
FAILED tests/test_hyper_connections.py::test_mhc_vit[2] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
=================== 2 failed, 30 passed, 1 skipped in 2.41s ====================</pre>

python313Packages.jupyterlab-execute-time
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5lb956nkxbb9x0ivg5vcwxw0hbkgc1jz-jupyterlab_execute_time-3.3.0.tar.gz
source root is jupyterlab_execute_time-3.3.0
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;jupyterlab_execute_time-3.3.0/yarn.lock&quot;
Running phase: patchPhase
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
ERROR Failed to parse /build/jupyterlab_execute_time-3.3.0/pyproject.toml: Invalid value (at line 4, column 5) </pre>

python313Packages.pytest-notebook
<pre>    )
    ^
pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is deprecated, please use (file_path: pathlib.Path)
see https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
=========================== short test summary info ============================
FAILED tests/test_plugin_collector.py::test_collection - Failed: remains unmatched: &#x27;*&lt;JupyterNbCollector*test_nb.ipynb&gt;*&#x27;
FAILED tests/test_plugin_collector.py::test_setup_with_skip_meta - Failed: remains unmatched: &#x27;*test_nb.ipynb*s*&#x27;
FAILED tests/test_plugin_collector.py::test_run_fail - Failed: remains unmatched: &#x27;*::nbregression(test_nb) FAILED*&#x27;
FAILED tests/test_plugin_collector.py::test_run_pass_with_meta - Failed: remains unmatched: &#x27;*::nbregression(test_nb) PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_help_message - Failed: remains unmatched: &#x27;nb_regression:&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-errors] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-timeout=100] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-force-regen] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_cmndline_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_ini_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_fail - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_pass - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_regen - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
=========== 14 failed, 53 passed, 1 skipped, 5 deselected in 11.17s ============</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.arviz-plots
<pre>FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[True-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist[False-False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[True-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-matplotlib] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-bokeh] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-plotly] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
FAILED tests/test_plots.py::TestPlots::test_plot_trace_dist_sample[False-none] - TypeError: Passing a Dataset as `data_vars` to the Dataset constructor is not supported. Use `ds.copy()` to create a copy of a Dataset.
============ 72 failed, 540 passed, 4 skipped in 235.39s (0:03:55) =============</pre>

python314Packages.hyper-connections
<pre>&gt;       v = ViT(
            image_size = 256,
            patch_size = 32,
            num_classes = 1000,
            dim = 1024,
            depth = 6,
            heads = 16,
            mlp_dim = 2048,
            dropout = 0.1,
            emb_dropout = 0.1,
            num_residual_streams = 4,
            num_dynamic_alpha_proposals = num_dynamic_alpha_proposals
        )
E       TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;

tests/test_hyper_connections.py:219: TypeError
=========================== short test summary info ============================
FAILED tests/test_hyper_connections.py::test_mhc_vit[1] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
FAILED tests/test_hyper_connections.py::test_mhc_vit[2] - TypeError: ViT.__init__() got an unexpected keyword argument &#x27;num_dynamic_alpha_proposals&#x27;
=================== 2 failed, 30 passed, 1 skipped in 19.86s ===================</pre>

python314Packages.pytest-notebook
<pre>    )
    ^
pytest.PytestRemovedIn9Warning: The (path: py.path.local) argument is deprecated, please use (file_path: pathlib.Path)
see https://docs.pytest.org/en/latest/deprecations.html#py-path-local-arguments-for-hooks-replaced-with-pathlib-path
=========================== short test summary info ============================
FAILED tests/test_plugin_collector.py::test_collection - Failed: remains unmatched: &#x27;*&lt;JupyterNbCollector*test_nb.ipynb&gt;*&#x27;
FAILED tests/test_plugin_collector.py::test_setup_with_skip_meta - Failed: remains unmatched: &#x27;*test_nb.ipynb*s*&#x27;
FAILED tests/test_plugin_collector.py::test_run_fail - Failed: remains unmatched: &#x27;*::nbregression(test_nb) FAILED*&#x27;
FAILED tests/test_plugin_collector.py::test_run_pass_with_meta - Failed: remains unmatched: &#x27;*::nbregression(test_nb) PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_help_message - Failed: remains unmatched: &#x27;nb_regression:&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-errors] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-exec-timeout=100] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_init[--nb-force-regen] - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_cmndline_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_ini_setting_init - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_fail - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_check_pass - Failed: remains unmatched: &#x27;*::test_nb PASSED*&#x27;
FAILED tests/test_plugin_fixture.py::test_nb_regression_fixture_regen - Failed: remains unmatched: &#x27;*::test_nb FAILED*&#x27;
=========== 14 failed, 53 passed, 1 skipped, 5 deselected in 13.12s ============</pre>

python314Packages.simple-dftd3
<pre>  /nix/store/zniv2gk6qcyr653gfsr92zx43vmrrpq5-python3.14-qcelemental-0.50.0rc3/lib/python3.14/site-packages/qcelemental/models/__init__.py:13: FutureWarning: qcelemental.models.v1 is active but incompatible with Python 3.14+ (pydantic.v1 is not available). Imports will provide non-functional placeholders; instantiating any v1 model will raise a RuntimeError. Please run on Python &lt; 3.14 or migrate to qcelemental.models.v2. See docs/MIGRATION.md
    from . import v1, v2

../../../nix/store/zniv2gk6qcyr653gfsr92zx43vmrrpq5-python3.14-qcelemental-0.50.0rc3/lib/python3.14/site-packages/qcelemental/util/serialization.py:6
  /nix/store/zniv2gk6qcyr653gfsr92zx43vmrrpq5-python3.14-qcelemental-0.50.0rc3/lib/python3.14/site-packages/qcelemental/util/serialization.py:6: UserWarning: Core Pydantic V1 functionality isn&#x27;t compatible with Python 3.14 or greater.
    from pydantic.v1.json import pydantic_encoder

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED dftd3/test_qcschema.py::test_energy_r2scan_d3bj[True] - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_energy_r2scan_d3bj[False] - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_energy_bp_d3zero[True] - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_energy_bp_d3zero[False] - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_gradient_b97d_d3bj - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_gradient_tpss_d3zero - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_error_noargs - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_error_nomethod - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_error_level - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
FAILED dftd3/test_qcschema.py::test_ghost_pbe_d3bj - RuntimeError: QCSchema v1 model &#x27;AtomicInput&#x27; cannot be instantiated in thi...
================== 10 failed, 35 passed, 3 warnings in 3.38s ===================</pre>
