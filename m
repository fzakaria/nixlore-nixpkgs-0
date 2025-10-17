From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sunpy: 7.0.1 -> 7.0.2, unbreak; python3Packages.astropy-extension-helpers: merge into python3Packages.extension-helpers
Date: Fri, 17 Oct 2025 19:06:31 +0000
Message-ID: <451089.c3416758778@nixpkgs.nixlore.dev>
In-Reply-To: <451089@nixpkgs.nixlore.dev>
References: <451089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451089#issuecomment-3416758778
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451089`
Commit: `777bff68be6cb3c0f8878b6e172cd5f8da61d9ca`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- picosnitch
- picosnitch.dist
- tartube
- tartube.dist

  :x: 45 packages failed to build:

- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.docling
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python312Packages.docling.dist
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.llama-index-readers-docling
- python312Packages.llama-index-readers-docling.dist
- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.torcheval
- python312Packages.torcheval.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist
- python313Packages.torcheval
- python313Packages.torcheval.dist
- rimsort

  :white_check_mark: 747 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- apkleaks
- apkleaks.dist
- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calibre
- checkov
- checkov.dist
- contact
- contact.dist
- cve-bin-tool
- cve-bin-tool.dist
- das
- das.dist
- deeptools
- deeptools.dist
- deface
- deface.dist
- easyocr (python313Packages.easyocr)
- easyocr.dist (python313Packages.easyocr.dist)
- exo
- exo.dist
- flattenReferencesGraph
- flattenReferencesGraph.dist
- home-assistant-component-tests.dremel_3d_printer
- home-assistant-component-tests.environment_canada
- hp2p
- hydrus
- hydrus.doc
- immich-machine-learning
- immich-machine-learning.dist
- jadx
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- multiqc
- multiqc.dist
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- newelle
- ome_zarr (python313Packages.ome-zarr)
- ome_zarr.dist (python313Packages.ome-zarr.dist)
- owocr
- owocr.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- prowler
- prowler.dist
- python312Packages.albumentations
- python312Packages.albumentations.dist
- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.aplpy
- python312Packages.aplpy.dist
- python312Packages.asdf-astropy
- python312Packages.asdf-astropy.dist
- python312Packages.asdf-wcs-schemas
- python312Packages.asdf-wcs-schemas.dist
- python312Packages.astropy
- python312Packages.astropy-healpix
- python312Packages.astropy-healpix.dist
- python312Packages.astropy.dist
- python312Packages.astroquery
- python312Packages.astroquery.dist
- python312Packages.ax-platform
- python312Packages.ax-platform.dist
- python312Packages.batchgenerators
- python312Packages.batchgenerators.dist
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.bumps
- python312Packages.bumps.dist
- python312Packages.casa-formats-io
- python312Packages.casa-formats-io.dist
- python312Packages.chart-studio
- python312Packages.chart-studio.dist
- python312Packages.compressai
- python312Packages.compressai.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.dash
- python312Packages.dash-bootstrap-components
- python312Packages.dash-bootstrap-components.dist
- python312Packages.dash-bootstrap-templates
- python312Packages.dash-bootstrap-templates.dist
- python312Packages.dash.dist
- python312Packages.dask-image
- python312Packages.dask-image.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.dremel3dpy
- python312Packages.dremel3dpy.dist
- python312Packages.drms
- python312Packages.drms.dist
- python312Packages.easyocr
- python312Packages.easyocr.dist
- python312Packages.energyflow
- python312Packages.energyflow.dist
- python312Packages.env-canada
- python312Packages.env-canada.dist
- python312Packages.experiment-utilities
- python312Packages.experiment-utilities.dist
- python312Packages.explorerscript
- python312Packages.explorerscript.dist
- python312Packages.extension-helpers
- python312Packages.extension-helpers.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.fastmri
- python312Packages.fastmri.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.glymur
- python312Packages.glymur.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.gstools
- python312Packages.gstools-cython
- python312Packages.gstools-cython.dist
- python312Packages.gstools.dist
- python312Packages.gwcs
- python312Packages.gwcs.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.halide (python312Packages.halide.lib)
- python312Packages.handout
- python312Packages.handout.dist
- python312Packages.hickle
- python312Packages.hickle.dist
- python312Packages.holistic-trace-analysis
- python312Packages.holistic-trace-analysis.dist
- python312Packages.hvplot
- python312Packages.hvplot.dist
- python312Packages.igraph
- python312Packages.igraph.dist
- python312Packages.imagecorruptions
- python312Packages.imagecorruptions.dist
- python312Packages.imageio
- python312Packages.imageio.dist
- python312Packages.insightface
- python312Packages.insightface.dist
- python312Packages.intake
- python312Packages.intake.dist
- python312Packages.iplotx
- python312Packages.iplotx.dist
- python312Packages.itables
- python312Packages.itables.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.kmapper
- python312Packages.kmapper.dist
- python312Packages.kokoro
- python312Packages.kokoro.dist
- python312Packages.leidenalg
- python312Packages.leidenalg.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.librosa
- python312Packages.librosa.dist
- python312Packages.lida
- python312Packages.lida.dist
- python312Packages.lime
- python312Packages.lime.dist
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
- python312Packages.meshtastic
- python312Packages.meshtastic.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.mlcroissant
- python312Packages.mlcroissant.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mung
- python312Packages.mung.dist
- python312Packages.muscima
- python312Packages.muscima.dist
- python312Packages.napari-svg
- python312Packages.napari-svg.dist
- python312Packages.neurokit2
- python312Packages.neurokit2.dist
- python312Packages.niaarm
- python312Packages.niaarm.dist
- python312Packages.nifty8
- python312Packages.nifty8.dist
- python312Packages.niworkflows
- python312Packages.niworkflows.dist
- python312Packages.ome-zarr
- python312Packages.ome-zarr.dist
- python312Packages.omrdatasettools
- python312Packages.omrdatasettools.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optuna
- python312Packages.optuna-dashboard
- python312Packages.optuna-dashboard.dist
- python312Packages.optuna.dist
- python312Packages.paddleocr
- python312Packages.paddleocr.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.photutils
- python312Packages.photutils.dist
- python312Packages.piano-transcription-inference
- python312Packages.piano-transcription-inference.dist
- python312Packages.pims
- python312Packages.pims.dist
- python312Packages.plopp
- python312Packages.plopp.dist
- python312Packages.plotly
- python312Packages.plotly.dist
- python312Packages.plotpy
- python312Packages.plotpy.dist
- python312Packages.psd-tools
- python312Packages.psd-tools.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pyannote-pipeline
- python312Packages.pyannote-pipeline.dist
- python312Packages.pyavm
- python312Packages.pyavm.dist
- python312Packages.pykrige
- python312Packages.pykrige.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.pyregion
- python312Packages.pyregion.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pyvo
- python312Packages.pyvo.dist
- python312Packages.radio-beam
- python312Packages.radio-beam.dist
- python312Packages.rawpy
- python312Packages.rawpy.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.rembg
- python312Packages.rembg.dist
- python312Packages.reproject
- python312Packages.reproject.dist
- python312Packages.resampy
- python312Packages.resampy.dist
- python312Packages.scikit-image
- python312Packages.scikit-image.dist
- python312Packages.scikit-tda
- python312Packages.scikit-tda.dist
- python312Packages.skytemple-dtef
- python312Packages.skytemple-dtef.dist
- python312Packages.skytemple-files
- python312Packages.skytemple-files.dist
- python312Packages.skytemple-ssb-debugger
- python312Packages.skytemple-ssb-debugger.dist
- python312Packages.slicedimage
- python312Packages.slicedimage.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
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
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.sunpy
- python312Packages.sunpy.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.synergy
- python312Packages.synergy.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.test-tube
- python312Packages.test-tube.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.tinygrad
- python312Packages.tinygrad.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchlibrosa
- python312Packages.torchlibrosa.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.viser
- python312Packages.viser.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.aplpy
- python313Packages.aplpy.dist
- python313Packages.asdf-astropy
- python313Packages.asdf-astropy.dist
- python313Packages.asdf-wcs-schemas
- python313Packages.asdf-wcs-schemas.dist
- python313Packages.astropy
- python313Packages.astropy-healpix
- python313Packages.astropy-healpix.dist
- python313Packages.astropy.dist
- python313Packages.astroquery
- python313Packages.astroquery.dist
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.bumps
- python313Packages.bumps.dist
- python313Packages.casa-formats-io
- python313Packages.casa-formats-io.dist
- python313Packages.chart-studio
- python313Packages.chart-studio.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.dash
- python313Packages.dash-bootstrap-components
- python313Packages.dash-bootstrap-components.dist
- python313Packages.dash-bootstrap-templates
- python313Packages.dash-bootstrap-templates.dist
- python313Packages.dash.dist
- python313Packages.dask-image
- python313Packages.dask-image.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.dremel3dpy
- python313Packages.dremel3dpy.dist
- python313Packages.drms
- python313Packages.drms.dist
- python313Packages.energyflow
- python313Packages.energyflow.dist
- python313Packages.env-canada
- python313Packages.env-canada.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.explorerscript
- python313Packages.explorerscript.dist
- python313Packages.extension-helpers
- python313Packages.extension-helpers.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.glymur
- python313Packages.glymur.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.gstools
- python313Packages.gstools-cython
- python313Packages.gstools-cython.dist
- python313Packages.gstools.dist
- python313Packages.gwcs
- python313Packages.gwcs.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.halide (python313Packages.halide.lib)
- python313Packages.handout
- python313Packages.handout.dist
- python313Packages.hickle
- python313Packages.hickle.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.hvplot
- python313Packages.hvplot.dist
- python313Packages.igraph
- python313Packages.igraph.dist
- python313Packages.imagecorruptions
- python313Packages.imagecorruptions.dist
- python313Packages.imageio
- python313Packages.imageio.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.intake
- python313Packages.intake.dist
- python313Packages.iplotx
- python313Packages.iplotx.dist
- python313Packages.itables
- python313Packages.itables.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kmapper
- python313Packages.kmapper.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.leidenalg
- python313Packages.leidenalg.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.lime
- python313Packages.lime.dist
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
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mung
- python313Packages.mung.dist
- python313Packages.muscima
- python313Packages.muscima.dist
- python313Packages.napari-svg
- python313Packages.napari-svg.dist
- python313Packages.neurokit2
- python313Packages.neurokit2.dist
- python313Packages.niaarm
- python313Packages.niaarm.dist
- python313Packages.nifty8
- python313Packages.nifty8.dist
- python313Packages.niworkflows
- python313Packages.niworkflows.dist
- python313Packages.omrdatasettools
- python313Packages.omrdatasettools.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.photutils
- python313Packages.photutils.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pims
- python313Packages.pims.dist
- python313Packages.plopp
- python313Packages.plopp.dist
- python313Packages.plotly
- python313Packages.plotly.dist
- python313Packages.plotpy
- python313Packages.plotpy.dist
- python313Packages.psd-tools
- python313Packages.psd-tools.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pyavm
- python313Packages.pyavm.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyregion
- python313Packages.pyregion.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pyvo
- python313Packages.pyvo.dist
- python313Packages.radio-beam
- python313Packages.radio-beam.dist
- python313Packages.rawpy
- python313Packages.rawpy.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.reproject
- python313Packages.reproject.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.scikit-image
- python313Packages.scikit-image.dist
- python313Packages.scikit-tda
- python313Packages.scikit-tda.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.skytemple-dtef
- python313Packages.skytemple-dtef.dist
- python313Packages.skytemple-files
- python313Packages.skytemple-files.dist
- python313Packages.skytemple-ssb-debugger
- python313Packages.skytemple-ssb-debugger.dist
- python313Packages.slicedimage
- python313Packages.slicedimage.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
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
- python313Packages.spectral-cube
- python313Packages.spectral-cube.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.sunpy
- python313Packages.sunpy.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.synergy
- python313Packages.synergy.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.viser
- python313Packages.viser.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- quark-engine
- quark-engine.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- serenityos-emoji-font
- skytemple
- skytemple.dist
- streamcontroller
- supergee
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.pkgs-lib
- theharvester
- theharvester.dist
- tts
- tts.dist
- unbook
- waypaper
- waypaper.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

python312Packages.gym
<pre>tests/vector/test_sync_vector_env.py .........................           [ 88%]
tests/vector/test_vector_env.py ......                                   [ 88%]
tests/vector/test_vector_env_info.py .....                               [ 89%]
tests/vector/test_vector_env_wrapper.py ..                               [ 89%]
tests/vector/test_vector_make.py .......                                 [ 89%]
tests/wrappers/test_atari_preprocessing.py ........                      [ 90%]
tests/wrappers/test_autoreset.py .................                       [ 91%]
tests/wrappers/test_clip_action.py .                                     [ 91%]
tests/wrappers/test_filter_observation.py .......                        [ 92%]
tests/wrappers/test_flatten.py ......                                    [ 92%]
tests/wrappers/test_flatten_observation.py .                             [ 92%]
tests/wrappers/test_gray_scale_observation.py ..                         [ 92%]
tests/wrappers/test_human_rendering.py .                                 [ 93%]
tests/wrappers/test_nested_dict.py ..........                            [ 93%]
tests/wrappers/test_normalize.py .....                                   [ 94%]
tests/wrappers/test_order_enforcing.py .................                 [ 95%]
tests/wrappers/test_passive_env_checker.py .....                         [ 95%]
tests/wrappers/test_pixel_observation.py ....                            [ 96%]
tests/wrappers/test_record_episode_statistics.py ...........             [ 97%]
tests/wrappers/test_record_video.py </pre>

python312Packages.sasmodels
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/9lns6mx64m304m6g18j4k0q7m3fj62fk-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/sesansdemo.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/jrmxrzvcszx28bx2p8rq5r6k600b0x2z-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python312Packages.torcheval
<pre>  /nix/store/ypg33zvfazayrj2ciadm29ycrr0kpn1g-python3.12-scikit-learn-1.7.1/lib/python3.12/site-packages/sklearn/metrics/_classification.py:1731: UndefinedMetricWarning: Recall is ill-defined and being set to 0.0 in labels with no true samples. Use `zero_division` parameter to control this behavior.
    _warn_prf(average, modifier, f&quot;{metric.capitalize()} is&quot;, result.shape[0])

tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_binned_auprc_class_valid_input
tests/metrics/classification/test_binned_auprc.py::TestBinaryBinnedAUPRC::test_with_randomized_binary_data_getter_single_task
  /build/source/torcheval/metrics/classification/binned_auprc.py:167: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return torch.tensor(result, device=self.device).nan_to_num(nan=0.0)

tests/metrics/classification/test_binned_precision_recall_curve.py::TestBinaryBinnedPrecisionRecallCurve::test_binary_binned_precision_recall_curve_class_base
tests/metrics/classification/test_binned_precision_recall_curve.py::TestBinaryBinnedPrecisionRecallCurve::test_binary_binned_precision_recall_curve_class_invalid_input
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:79: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
====== 4 failed, 429 passed, 10 skipped, 34 warnings in 425.97s (0:07:05) ======</pre>

python313Packages.sasmodels
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/sesansdemo.py&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/5x6qv3l05ykslysl3k94hz4vxf88hnfs-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python313Packages.torcheval
<pre>  /nix/store/y9d3ah0s10wfb54zbpxdwqy8v44vqafs-python3.13-scikit-learn-1.7.1/lib/python3.13/site-packages/sklearn/metrics/_classification.py:1731: UndefinedMetricWarning: Precision is ill-defined and being set to 0.0 in labels with no predicted samples. Use `zero_division` parameter to control this behavior.
    _warn_prf(average, modifier, f&quot;{metric.capitalize()} is&quot;, result.shape[0])

tests/metrics/functional/classification/test_recall.py::TestMulticlassRecall::test_nan_handling
tests/metrics/classification/test_recall.py::TestMulticlassRecall::test_recall_class_nan_handling
  /nix/store/y9d3ah0s10wfb54zbpxdwqy8v44vqafs-python3.13-scikit-learn-1.7.1/lib/python3.13/site-packages/sklearn/metrics/_classification.py:1731: UndefinedMetricWarning: Recall is ill-defined and being set to 0.0 in labels with no true samples. Use `zero_division` parameter to control this behavior.
    _warn_prf(average, modifier, f&quot;{metric.capitalize()} is&quot;, result.shape[0])

tests/metrics/classification/test_binned_precision_recall_curve.py::TestBinaryBinnedPrecisionRecallCurve::test_binary_binned_precision_recall_curve_class_base
tests/metrics/classification/test_binned_precision_recall_curve.py::TestBinaryBinnedPrecisionRecallCurve::test_binary_binned_precision_recall_curve_class_invalid_input
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:79: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
====== 4 failed, 429 passed, 10 skipped, 37 warnings in 584.44s (0:09:44) ======</pre>
