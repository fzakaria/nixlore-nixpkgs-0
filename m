From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.pillow-heif: 1.4.0 -> 1.8.0
Date: Mon, 26 Oct 2026 23:25:59 +0000
Message-ID: <572479.c6429741689@nixpkgs.nixlore.dev>
In-Reply-To: <572479@nixpkgs.nixlore.dev>
References: <572479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572479#issuecomment-6429741689
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sunpy fails on `master`.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572479 --skip-package serenityos-emoji-font`
Commit: `81e89999cf583be4a3d6f32c3dc8387de955482e`

---
### `x86_64-linux`

  :fast_forward: 20 packages marked as broken and skipped:

- docling
- docling-serve
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.flet
- python313Packages.flet-cli
- python313Packages.flet-desktop
- python313Packages.flet-web
- python313Packages.llama-index-readers-docling
- python313Packages.reflex-chakra
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.flet
- python314Packages.flet-cli
- python314Packages.flet-desktop
- python314Packages.flet-web

  :x: 1 package failed to build:

- python313Packages.sunpy

  :white_check_mark: 311 packages built:

- aider-chat-full
- aider-chat-with-help
- alpaca
- apkleaks
- babeldoc
- backgroundremover
- checkov
- contact
- copyparty
- copyparty-full-buggy
- copyparty-most
- cve-bin-tool
- das
- deeptools
- deface
- easyocr (python313Packages.easyocr)
- flatten-references-graph
- heretic (python313Packages.heretic-llm)
- hp2p
- hydrus
- immich-machine-learning
- jadx
- libretranslate (python313Packages.libretranslate)
- mealie
- meshtastic
- minari (python313Packages.minari)
- multiqc
- napari
- newelle
- ocrmypdf (python313Packages.ocrmypdf)
- ome_zarr (python313Packages.ome-zarr)
- openmotor
- owocr
- paperless-ngx
- prowler
- python313Packages.albumentations
- python313Packages.ale-py
- python313Packages.amd-quark
- python313Packages.aplpy
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.baselines
- python313Packages.brax
- python313Packages.bsuite
- python313Packages.bumps
- python313Packages.catboost
- python313Packages.cltk
- python313Packages.clu
- python313Packages.codecarbon
- python313Packages.color-matcher
- python313Packages.compressai
- python313Packages.corner
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-templates
- python313Packages.dask-image
- python313Packages.dm-sonnet
- python313Packages.dremel3dpy
- python313Packages.energyflow
- python313Packages.env-canada
- python313Packages.experiment-utilities
- python313Packages.explorerscript
- python313Packages.fastai
- python313Packages.fastmri
- python313Packages.gdsfactory
- python313Packages.glymur
- python313Packages.gradio
- python313Packages.gym
- python313Packages.gymnasium
- python313Packages.halide
- python313Packages.handout
- python313Packages.hvplot
- python313Packages.igraph
- python313Packages.imagecorruptions
- python313Packages.imageio
- python313Packages.insightface
- python313Packages.intake
- python313Packages.iplotx
- python313Packages.itables
- python313Packages.k-diffusion
- python313Packages.kmapper
- python313Packages.kokoro
- python313Packages.leidenalg
- python313Packages.lerobot
- python313Packages.lida
- python313Packages.lime
- python313Packages.llama-cloud
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-core
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai-like
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-legacy
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-node-parser-docling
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
- python313Packages.meshtastic
- python313Packages.moviepy
- python313Packages.multiscale-spatial-image
- python313Packages.mung
- python313Packages.muscima
- python313Packages.napari
- python313Packages.napari-svg
- python313Packages.neurokit2
- python313Packages.ngff-zarr
- python313Packages.niaarm
- python313Packages.niworkflows
- python313Packages.nutpie
- python313Packages.ocrmypdf_16
- python313Packages.omrdatasettools
- python313Packages.open-clip-torch
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.paddleocr
- python313Packages.pettingzoo
- python313Packages.pillow-heif
- python313Packages.pims
- python313Packages.plopp
- python313Packages.plotly
- python313Packages.plotpy
- python313Packages.psd-tools
- python313Packages.pvextractor
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.pyrender
- python313Packages.pytorch-bench
- python313Packages.rawpy
- python313Packages.reflex
- python313Packages.rembg
- python313Packages.rendercanvas
- python313Packages.reproject
- python313Packages.sasmodels
- python313Packages.scikit-image
- python313Packages.scikit-tda
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.skytemple-dtef
- python313Packages.skytemple-files
- python313Packages.skytemple-ssb-debugger
- python313Packages.slicedimage
- python313Packages.smolagents
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.spectral-cube
- python313Packages.stable-baselines3
- python313Packages.stytra
- python313Packages.synergy
- python313Packages.tcia-utils
- python313Packages.tensorflow-datasets
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tianshou
- python313Packages.translatehtml
- python313Packages.txtai
- python313Packages.vegafusion
- python313Packages.viser
- python313Packages.vmas
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-localize
- python313Packages.wagtail-modeladmin
- python313Packages.wandb
- python313Packages.webdataset
- whisperx (python313Packages.whisperx)
- python313Packages.willow
- python314Packages.albumentations
- python314Packages.amd-quark
- python314Packages.aplpy
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.ax-platform
- python314Packages.bsuite
- python314Packages.bumps
- python314Packages.catboost
- python314Packages.codecarbon
- python314Packages.color-matcher
- python314Packages.compressai
- python314Packages.corner
- python314Packages.dash
- python314Packages.dash-bootstrap-components
- python314Packages.dash-bootstrap-templates
- python314Packages.dask-image
- python314Packages.dremel3dpy
- python314Packages.easyocr
- python314Packages.env-canada
- python314Packages.experiment-utilities
- python314Packages.explorerscript
- python314Packages.fastmri
- python314Packages.glymur
- python314Packages.gradio
- python314Packages.gym
- python314Packages.halide
- python314Packages.handout
- python314Packages.heretic-llm
- python314Packages.hvplot
- python314Packages.igraph
- python314Packages.imagecorruptions
- python314Packages.imageio
- python314Packages.insightface
- python314Packages.intake
- python314Packages.iplotx
- python314Packages.itables
- python314Packages.k-diffusion
- python314Packages.kmapper
- python314Packages.leidenalg
- python314Packages.lida
- python314Packages.lime
- python314Packages.meshtastic
- python314Packages.moviepy
- python314Packages.multiscale-spatial-image
- python314Packages.mung
- python314Packages.muscima
- python314Packages.napari
- python314Packages.napari-svg
- python314Packages.neurokit2
- python314Packages.ngff-zarr
- python314Packages.niaarm
- python314Packages.niworkflows
- python314Packages.ocrmypdf
- python314Packages.ocrmypdf_16
- python314Packages.omrdatasettools
- python314Packages.open-clip-torch
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.pillow-heif
- python314Packages.pims
- python314Packages.plopp
- python314Packages.plotly
- python314Packages.plotpy
- python314Packages.psd-tools
- python314Packages.pvextractor
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pymoo
- python314Packages.pyrender
- python314Packages.pytorch-bench
- python314Packages.rawpy
- python314Packages.rembg
- python314Packages.rendercanvas
- python314Packages.reproject
- python314Packages.sasmodels
- python314Packages.scikit-image
- python314Packages.scikit-tda
- python314Packages.skytemple-dtef
- python314Packages.skytemple-files
- python314Packages.skytemple-ssb-debugger
- python314Packages.slicedimage
- python314Packages.smolagents
- python314Packages.spacy-loggers
- python314Packages.spectral-cube
- python314Packages.stytra
- python314Packages.sunpy
- python314Packages.synergy
- python314Packages.tcia-utils
- python314Packages.txtai
- python314Packages.vegafusion
- python314Packages.viser
- python314Packages.wagtail
- python314Packages.wagtail-factories
- python314Packages.wagtail-localize
- python314Packages.wagtail-modeladmin
- python314Packages.wandb
- python314Packages.webdataset
- python314Packages.whisperx
- python314Packages.willow
- quark-engine
- rclip
- rembg
- rimsort
- sasview
- scantpaper
- skytemple
- sptk
- streamcontroller
- strictdoc
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.dremel_3d_printer
- tests.home-assistant-components.environment_canada
- theharvester
- tts
- waypaper
- whisper-ctranslate2

---

python313Packages.sunpy
<pre>../../nix/store/8rq2p4mj679q96bvisvlkddlkg0i46ka-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/8rq2p4mj679q96bvisvlkddlkg0i46ka-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: asdf_schema_tests_enabled

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/8rq2p4mj679q96bvisvlkddlkg0i46ka-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/8rq2p4mj679q96bvisvlkddlkg0i46ka-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-results-path

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

../../nix/store/8rq2p4mj679q96bvisvlkddlkg0i46ka-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/8rq2p4mj679q96bvisvlkddlkg0i46ka-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: mpl-use-full-test-name

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================================================================= short test summary info ==============================================================================
FAILED sunpy/util/tests/test_logger.py::test_sunpy_warnings_logging - assert 2 == 1
 +  where 2 = len(WarningsChecker(record=True))
===================================================== 1 failed, 1343 passed, 183 skipped, 113 deselected, 4 warnings in 10.71s =====================================================</pre>
