From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.torch:_ensure_torch_compile_can?= =?utf-8?q?_find_and_use_gcc_from=E2=80=A6?=
Date: Sat, 27 Sep 2025 20:10:26 +0000
Message-ID: <446105.c3342016982@nixpkgs.nixlore.dev>
In-Reply-To: <446105@nixpkgs.nixlore.dev>
References: <446105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446105#issuecomment-3342016982
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446105 --skip-package-regex python312Packages.*`
Commit: `e32b31c7ef958d0be33c2b0e5d7eb403e2d5126c`

---
### `x86_64-linux`

  :x: 18 packages failed to build:

- beets-unstable (beetsPackages.beets-unstable)
- beets-unstable.dist (beetsPackages.beets-unstable.dist)
- beets-unstable.doc (beetsPackages.beets-unstable.doc)
- beets-unstable.man (beetsPackages.beets-unstable.man)
- python313Packages.ax-platform
- python313Packages.ax-platform.dist
- python313Packages.flyingsquid
- python313Packages.flyingsquid.dist
- python313Packages.funsor
- python313Packages.funsor.dist
- python313Packages.imagededup
- python313Packages.imagededup.dist
- python313Packages.pgmpy
- python313Packages.pgmpy.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.torcheval
- python313Packages.torcheval.dist

  :white_check_mark: 583 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- backgroundremover
- backgroundremover.dist
- beets (beetsPackages.beets, beetsPackages.beets-stable, python313Packages.beets)
- beets.dist (beetsPackages.beets-stable.dist, beetsPackages.beets.dist, python313Packages.beets.dist)
- beets.doc (beetsPackages.beets-stable.doc, beetsPackages.beets.doc, python313Packages.beets.doc)
- beets.man (beetsPackages.beets-stable.man, beetsPackages.beets.man, python313Packages.beets.man)
- calibre
- contact
- contact.dist
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- dbx
- dbx.dist
- docling (python313Packages.docling)
- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- docling.dist (python313Packages.docling.dist)
- easyocr (python313Packages.easyocr)
- easyocr.dist (python313Packages.easyocr.dist)
- exo
- exo.dist
- frigate
- home-assistant-component-tests.tami4
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- mlflow-server
- mlflow-server.dist
- mokuro
- mokuro.dist
- newelle
- open-webui
- open-webui.dist
- openai-whisper (python313Packages.openai-whisper)
- openai-whisper.dist (python313Packages.openai-whisper.dist)
- opensplat
- opensplatWithCuda
- owocr
- owocr.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.albumentations
- python313Packages.albumentations.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.apptools
- python313Packages.apptools.dist
- python313Packages.apricot-select
- python313Packages.apricot-select.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.asteroid-filterbanks
- python313Packages.asteroid-filterbanks.dist
- python313Packages.attacut
- python313Packages.attacut.dist
- python313Packages.augmax
- python313Packages.augmax.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.bitsandbytes
- python313Packages.bitsandbytes.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.blosc2
- python313Packages.blosc2.dist
- python313Packages.botorch
- python313Packages.botorch.dist
- python313Packages.captum
- python313Packages.captum.dist
- python313Packages.clean-fid
- python313Packages.clean-fid.dist
- python313Packages.cleanvision
- python313Packages.cleanvision.dist
- python313Packages.clip
- python313Packages.clip-anytorch
- python313Packages.clip-anytorch.dist
- python313Packages.clip.dist
- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressai
- python313Packages.compressai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.cut-cross-entropy
- python313Packages.cut-cross-entropy.dist
- python313Packages.cvxpy
- python313Packages.cvxpy.dist
- python313Packages.dctorch
- python313Packages.dctorch.dist
- python313Packages.deepdish
- python313Packages.deepdish.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.deepwave
- python313Packages.deepwave.dist
- python313Packages.detectron2
- python313Packages.detectron2.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist
- python313Packages.docling-parse
- python313Packages.docling-parse.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.einops
- python313Packages.einops.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.envisage
- python313Packages.envisage.dist
- python313Packages.experiment-utilities
- python313Packages.experiment-utilities.dist
- python313Packages.facenet-pytorch
- python313Packages.facenet-pytorch.dist
- python313Packages.fairscale
- python313Packages.fairscale.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.fickling
- python313Packages.fickling.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.flammkuchen
- python313Packages.flammkuchen.dist
- python313Packages.fvcore
- python313Packages.fvcore.dist
- python313Packages.geotorch
- python313Packages.geotorch.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.gpytorch
- python313Packages.gpytorch.dist
- python313Packages.grad-cam
- python313Packages.grad-cam.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.graphtage
- python313Packages.graphtage.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.h5io
- python313Packages.h5io.dist
- python313Packages.holistic-trace-analysis
- python313Packages.holistic-trace-analysis.dist
- python313Packages.hyper-connections
- python313Packages.hyper-connections.dist
- python313Packages.ignite
- python313Packages.ignite.dist
- python313Packages.insightface
- python313Packages.insightface.dist
- python313Packages.invisible-watermark
- python313Packages.invisible-watermark.dist
- python313Packages.iopath
- python313Packages.iopath.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.julius
- python313Packages.julius.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.kornia
- python313Packages.kornia-rs
- python313Packages.kornia-rs.dist
- python313Packages.kornia.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.lancedb
- python313Packages.lancedb.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.layoutparser
- python313Packages.layoutparser.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.lightning
- python313Packages.lightning.dist
- python313Packages.linear-operator
- python313Packages.linear-operator.dist
- python313Packages.lion-pytorch
- python313Packages.lion-pytorch.dist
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
- python313Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling.dist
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
- python313Packages.llguidance
- python313Packages.llguidance.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.local-attention
- python313Packages.local-attention.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mdtraj
- python313Packages.mdtraj.dist
- python313Packages.meshtastic
- python313Packages.meshtastic.dist
- python313Packages.mim-solvers
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.mlflow
- python313Packages.mlflow.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.mne
- python313Packages.mne.dist
- python313Packages.monai
- python313Packages.monai.dist
- python313Packages.monotonic-alignment-search
- python313Packages.monotonic-alignment-search.dist
- python313Packages.monty
- python313Packages.monty.dist
- python313Packages.nianet
- python313Packages.nianet.dist
- python313Packages.noisereduce
- python313Packages.noisereduce.dist
- python313Packages.nvidia-dlprof-pytorch-nvtx
- python313Packages.nvidia-dlprof-pytorch-nvtx.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum.dist
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.optuna-dashboard.dist
- python313Packages.optuna.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.osqp
- python313Packages.osqp.dist
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.pandantic
- python313Packages.pandantic.dist
- python313Packages.pandas-stubs
- python313Packages.pandas-stubs.dist
- python313Packages.pandera
- python313Packages.pandera.dist
- python313Packages.pdfplumber
- python313Packages.pdfplumber.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.pepit
- python313Packages.pepit.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pomegranate
- python313Packages.pomegranate.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyannote-pipeline
- python313Packages.pyannote-pipeline.dist
- python313Packages.pylance
- python313Packages.pylance.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyro-ppl
- python313Packages.pyro-ppl.dist
- python313Packages.pyseries
- python313Packages.pyseries.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.pytorch-memlab
- python313Packages.pytorch-memlab.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist
- python313Packages.pytorch-msssim
- python313Packages.pytorch-msssim.dist
- python313Packages.pytorch-pfn-extras
- python313Packages.pytorch-pfn-extras.dist
- python313Packages.pytorch-tabnet
- python313Packages.pytorch-tabnet.dist
- python313Packages.pytorch3d
- python313Packages.pytorch3d.dist
- python313Packages.pytorchviz
- python313Packages.pytorchviz.dist
- python313Packages.qpsolvers
- python313Packages.qpsolvers.dist
- python313Packages.qutip
- python313Packages.qutip.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- python313Packages.resampy
- python313Packages.resampy.dist
- python313Packages.resize-right
- python313Packages.resize-right.dist
- python313Packages.rlcard
- python313Packages.rlcard.dist
- python313Packages.roma
- python313Packages.roma.dist
- python313Packages.rotary-embedding-torch
- python313Packages.rotary-embedding-torch.dist
- python313Packages.safetensors
- python313Packages.safetensors.dist
- python313Packages.sagemaker-mlflow
- python313Packages.sagemaker-mlflow.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.scikit-survival
- python313Packages.scikit-survival.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.shap
- python313Packages.shap.dist
- python313Packages.slicer
- python313Packages.slicer.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.snorkel
- python313Packages.snorkel.dist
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
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- python313Packages.tables
- python313Packages.tables.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorboardx
- python313Packages.tensorboardx.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch (python313Packages.torchWithoutCuda, python313Packages.torchWithoutRocm)
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-geometric
- python313Packages.torch-geometric.dist
- python313Packages.torch-no-triton
- python313Packages.torch-no-triton.cxxdev
- python313Packages.torch-no-triton.dev
- python313Packages.torch-no-triton.dist
- python313Packages.torch-no-triton.lib
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torch-tb-profiler
- python313Packages.torch-tb-profiler.dist
- python313Packages.torch.cxxdev (python313Packages.torchWithoutCuda.cxxdev, python313Packages.torchWithoutRocm.cxxdev)
- python313Packages.torch.dev (python313Packages.torchWithoutCuda.dev, python313Packages.torchWithoutRocm.dev)
- python313Packages.torch.dist (python313Packages.torchWithoutCuda.dist, python313Packages.torchWithoutRocm.dist)
- python313Packages.torch.lib (python313Packages.torchWithoutCuda.lib, python313Packages.torchWithoutRocm.lib)
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python313Packages.torchWithVulkan
- python313Packages.torchWithVulkan.cxxdev
- python313Packages.torchWithVulkan.dev
- python313Packages.torchWithVulkan.dist
- python313Packages.torchWithVulkan.lib
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchbench
- python313Packages.torchbench.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchdiffeq
- python313Packages.torchdiffeq.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.torchio
- python313Packages.torchio.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- python313Packages.torchprofile
- python313Packages.torchprofile.dist
- python313Packages.torchsde
- python313Packages.torchsde.dist
- python313Packages.torchsnapshot
- python313Packages.torchsnapshot.dist
- python313Packages.torchsummary
- python313Packages.torchsummary.dist
- python313Packages.torchtnt
- python313Packages.torchtnt-nightly
- python313Packages.torchtnt-nightly.dist
- python313Packages.torchtnt.dist
- python313Packages.torchvision
- python313Packages.torchvision.dist
- python313Packages.trainer
- python313Packages.trainer.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.treescope
- python313Packages.treescope.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.ttach
- python313Packages.ttach.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.ultralytics
- python313Packages.ultralytics-thop
- python313Packages.ultralytics-thop.dist
- python313Packages.ultralytics.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.x-transformers
- python313Packages.x-transformers.dist
- python313Packages.xarray-einstats
- python313Packages.xarray-einstats.dist
- python313Packages.xformers
- python313Packages.xformers.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rlama
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)
- supergee
- tocpdf
- tocpdf.dist
- unbook
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vllm
- vllm.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-faster-whisper
- wyoming-faster-whisper.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

beets-unstable
<pre>play                                                            play
playlist                                                        playlist
plexupdate                                                      plexupdate
random                                                          random
replace                                                       &lt;
replaygain                                                      replaygain
rewrite                                                         rewrite
scrub                                                           scrub
smartplaylist                                                   smartplaylist
sonosupdate                                                     sonosupdate
spotify                                                         spotify
subsonicplaylist                                                subsonicplaylist
subsonicupdate                                                  subsonicupdate
substitute                                                      substitute
the                                                             the
thumbnails                                                      thumbnails
types                                                           types
unimported                                                      unimported
web                                                             web
zero                                                            zero</pre>

python313Packages.ax-platform
<pre>  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.scale_kernel.ScaleKernel&#x27;&gt;
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_get_model - AttributeError: &#x27;MultiTaskGP&#x27; object has no attribute &#x27;task_covar_module&#x27;. Did you mean: &#x27;covar_module&#x27;?
FAILED ax/models/tests/test_botorch_defaults.py::BotorchDefaultsTest::test_pass_customized_prior - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/tests/test_botorch_model.py::LegacyBoTorchGeneratorTest::test_fixed_prior_LegacyBoTorchGenerator - AttributeError: &#x27;ProductKernel&#x27; object has no attribute &#x27;base_kernel&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_discrete_too_many_choices - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_acquisition.py::AcquisitionTest::test_optimize_acqf_mixed_alternating - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_construct_model - AssertionError: 6 != 4
FAILED ax/models/torch/tests/test_surrogate.py::SurrogateTest::test_fit_multiple_model_configs - AssertionError: ProductKernel(
  (kernels): ModuleList(
    (0): LinearKernel(
      (raw_variance_constraint): Positive()
    )
    (1): IndexKernel(
      (raw_var_constraint): Positive()
    )
  )
) is not an instance of &lt;class &#x27;gpytorch.kernels.linear_kernel.LinearKernel&#x27;&gt;
FAILED ax/utils/testing/tests/test_mock.py::TestMock::test_mixed_optimizer_mocks - AttributeError: &#x27;list&#x27; object has no attribute &#x27;items&#x27;
== 12 failed, 1348 passed, 99 deselected, 9004 warnings in 3503.81s (0:58:23) ==</pre>

python313Packages.funsor
<pre>Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_torch_save\) --numprocesses=16
ImportError while loading conftest &#x27;/build/source/test/conftest.py&#x27;.
test/conftest.py:14: in &lt;module&gt;
    funsor.util.set_backend(_BACKEND)
funsor/util.py:246: in set_backend
    import funsor.torch  # noqa: F401
    ^^^^^^^^^^^^^^^^^^^
funsor/torch/__init__.py:15: in &lt;module&gt;
    from . import distributions as _
funsor/torch/distributions.py:112: in &lt;module&gt;
    locals()[dist_name] = make_dist(_get_pyro_dist(dist_name), param_names=param_names)
                          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
funsor/distribution.py:377: in make_dist
    param_names = tuple(
funsor/distribution.py:380: in &lt;genexpr&gt;
    if name in backend_dist_class.arg_constraints
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E   TypeError: argument of type &#x27;property&#x27; is not iterable</pre>

python313Packages.imagededup
<pre>Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/q8gb2zlc6x12zib5x9pnb69n6qw15vas-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_retrieval.py&quot;
Running phase: patchPhase
applying patch /nix/store/g7m7k9c2v4070gjz56izzgy5m61qf1yp-pytest-warnings-none.patch
patching file tests/test_cnn.py
Hunk #2 FAILED at 892.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_cnn.py.rej
patching file tests/test_hashing.py
Hunk #2 FAILED at 801.
1 out of 2 hunks FAILED -- saving rejects to file tests/test_hashing.py.rej</pre>

python313Packages.pgmpy
<pre>adding &#x27;pgmpy/utils/example_models/paths.txt&#x27;
adding &#x27;pgmpy/utils/example_models/pigs.bif.gz&#x27;
adding &#x27;pgmpy/utils/example_models/sachs.bif.gz&#x27;
adding &#x27;pgmpy/utils/example_models/survey.bif.gz&#x27;
adding &#x27;pgmpy/utils/example_models/water.bif.gz&#x27;
adding &#x27;pgmpy/utils/example_models/win95pts.bif.gz&#x27;
adding &#x27;pgmpy-1.0.0.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;pgmpy-1.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pgmpy-1.0.0.dist-info/METADATA&#x27;
adding &#x27;pgmpy-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;pgmpy-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;pgmpy-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pgmpy-1.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pgmpy-1.0.0-py3-none-any.whl
  - pyro-ppl not installed</pre>

python313Packages.syne-tune
<pre>tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /build/source/tst/schedulers/test_botorch_transfer.py:44: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    return ((encoding &gt;= 0) &amp; (encoding &lt;= 1) &amp; ~pd.isna(encoding)).all()

tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list0]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[False-task_id_list1]
tst/schedulers/test_botorch_transfer.py::test_transfer_samples_added_and_encoding[True-task_id_list2]
  /build/source/tst/schedulers/test_botorch_transfer.py:95: DeprecationWarning: __array__ implementation doesn&#x27;t accept a copy keyword, so passing copy=False failed. __array__ must implement &#x27;dtype&#x27; and &#x27;copy&#x27; keyword arguments. To learn more, see the migration guide https://numpy.org/devdocs/numpy_2_0_migration_guide.html#adapting-to-changes-in-the-copy-keyword
    for encoding in np.array(scheduler.searcher._config_to_feature_matrix(old_confs)):

tst/test_config_space.py::test_convert_config_space
tst/test_config_space.py::test_convert_config_space
  /nix/store/k00z5ik929sxdjmraszs0r1wwwdgx02w-python3.13-ray-2.49.2/lib/python3.13/site-packages/ray/tune/search/sample.py:178: RayDeprecationWarning: The `base` argument is deprecated. Please remove it as it is not actually needed in this method.
    _warn_for_base()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tst/trial_backend/test_local_trial_backend.py::test_local_backend_checkpoint - Failed: Timeout (&gt;7.0s) from pytest-timeout.
= 1 failed, 553 passed, 87 skipped, 4 deselected, 21 warnings in 127.30s (0:02:07) =</pre>

python313Packages.torcheval
<pre>    _warn_prf(average, modifier, f&quot;{metric.capitalize()} is&quot;, result.shape[0])

tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_base
tests/metrics/classification/test_binned_precision_recall_curve.py::TestMulticlassBinnedPrecisionRecallCurve::test_multiclass_binned_precision_recall_curve_class_invalid_input
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:198: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

tests/metrics/classification/test_binned_precision_recall_curve.py::TestMultilabelBinnedPrecisionRecallCurve::test_multilabel_binned_precision_recall_curve_invalid_input
tests/metrics/classification/test_binned_precision_recall_curve.py::TestMultilabelBinnedPrecisionRecallCurve::test_multilabel_binned_precision_recall_curve_random_data
tests/metrics/classification/test_binned_precision_recall_curve.py::TestMultilabelBinnedPrecisionRecallCurve::test_multilabel_binned_precision_recall_curve_threshold_specified_as_tensor
  /build/source/torcheval/metrics/classification/binned_precision_recall_curve.py:340: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    else torch.tensor(threshold, device=self.device)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/classification/test_auroc.py::TestBinaryAUROC::test_auroc_class_update_input_shape_different - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/functional/classification/test_auroc.py::TestBinaryAUROC::test_auroc_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
FAILED tests/metrics/window/test_auroc.py::TestWindowedBinaryAUROC::test_auroc_class_base - AssertionError: The values for attribute &#x27;dtype&#x27; do not match: torch.float64 != torch.float32.
====== 4 failed, 429 passed, 10 skipped, 41 warnings in 336.76s (0:05:36) ======</pre>
