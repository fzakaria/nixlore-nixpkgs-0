From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.torch: fix inductor on darwin
Date: Mon, 29 Jun 2026 22:34:26 +0000
Message-ID: <535046.c4837836500@nixpkgs.nixlore.dev>
In-Reply-To: <535046@nixpkgs.nixlore.dev>
References: <535046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535046#issuecomment-4837836500
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535046`
Commit: `e064e40c9167a5e07420c3a852cc933601def667`

---
### `aarch64-darwin`

  :x: 52 packages failed to build:

- exo
- optiland
- python313Packages.cltk
- python313Packages.gradio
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
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.smolagents
- python313Packages.stytra
- python313Packages.torchmd-net
- whisperx (python313Packages.whisperx)
- python313Packages.xgrammar
- python314Packages.gradio
- python314Packages.lm-eval
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.smolagents
- python314Packages.stytra
- python314Packages.torchmd-net
- python314Packages.whisperx
- python314Packages.xgrammar
- rembg
- tts
- unstructured-api

  :white_check_mark: 459 packages built:

- backgroundremover
- easyocr (python313Packages.easyocr)
- heretic (python313Packages.heretic-llm)
- hns
- lacus
- libretranslate (python313Packages.libretranslate)
- markitdown-mcp
- mokuro
- obliteratus
- openai-whisper (python313Packages.openai-whisper)
- openllm
- opensplat
- pianotrans
- pocket-tts (python313Packages.pocket-tts)
- python313Packages.accelerate
- python313Packages.albumentations
- python313Packages.amd-quark
- python313Packages.anndata
- python313Packages.apptools
- python313Packages.apricot-select
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.array-api-compat
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.asteroid-filterbanks
- python313Packages.attacut
- python313Packages.augmax
- python313Packages.ax-platform
- python313Packages.bitsandbytes
- python313Packages.blosc2
- python313Packages.botorch
- python313Packages.captum
- python313Packages.clean-fid
- python313Packages.cleanvision
- python313Packages.clip
- python313Packages.clip-anytorch
- python313Packages.cnvkit
- python313Packages.colbert-ai
- python313Packages.compressai
- python313Packages.compressed-tensors
- python313Packages.corner
- python313Packages.ctranslate2
- python313Packages.curated-transformers
- python313Packages.cvxpy
- python313Packages.dctorch
- python313Packages.deepdish
- python313Packages.deepsearch-toolkit
- python313Packages.detectron2
- python313Packages.diffusers
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.e3nn
- python313Packages.effdet
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.envisage
- python313Packages.experiment-utilities
- python313Packages.facenet-pytorch
- python313Packages.fairscale
- python313Packages.fastai
- python313Packages.faster-whisper
- python313Packages.fastmri
- python313Packages.fickling
- python313Packages.finetuning-scheduler
- python313Packages.fireworks-ai
- python313Packages.flammkuchen
- python313Packages.flash-linear-attention
- python313Packages.flyingsquid
- python313Packages.funsor
- python313Packages.fvcore
- python313Packages.geotorch
- python313Packages.gliner
- python313Packages.gluonts
- python313Packages.gpytorch
- python313Packages.grad-cam
- python313Packages.graphtage
- python313Packages.guidance
- python313Packages.h5io
- python313Packages.hoptorch
- python313Packages.hyper-connections
- python313Packages.ignite
- python313Packages.imagededup
- python313Packages.imgcat
- python313Packages.invisible-watermark
- python313Packages.iopath
- python313Packages.jaxopt
- python313Packages.julius
- python313Packages.k-diffusion
- python313Packages.kornia
- python313Packages.kornia-rs
- python313Packages.lacuscore
- python313Packages.lancedb
- python313Packages.langchain-fireworks
- python313Packages.layoutparser
- python313Packages.lerobot
- python313Packages.lightning
- python313Packages.linear-operator
- python313Packages.lion-pytorch
- python313Packages.llguidance
- python313Packages.local-attention
- python313Packages.lpips
- python313Packages.mace-torch
- python313Packages.manga-ocr
- python313Packages.markitdown
- python313Packages.mayavi
- python313Packages.mdtraj
- python313Packages.mflux
- python313Packages.mhcflurry
- python313Packages.mim-solvers
- python313Packages.mistral-common
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mne
- python313Packages.monai
- python313Packages.monotonic-alignment-search
- python313Packages.monty
- python313Packages.nianet
- python313Packages.noisereduce
- python313Packages.nvdlfw-inspect
- python313Packages.nvidia-dlprof-pytorch-nvtx
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxscript
- python313Packages.open-clip-torch
- python313Packages.opt-einsum-fx
- python313Packages.optiland
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.osqp
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.paddleocr
- python313Packages.paddlepaddle
- python313Packages.pandantic
- python313Packages.pandas-stubs
- python313Packages.pandera
- python313Packages.pdfplumber
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.pepit
- python313Packages.pettingzoo
- python313Packages.pgmpy
- python313Packages.piano-transcription-inference
- python313Packages.pomegranate
- python313Packages.pyannote-audio
- python313Packages.pyannote-pipeline
- python313Packages.pyg-lib
- python313Packages.pylance
- python313Packages.pymanopt
- python313Packages.pymoo
- python313Packages.pypasser
- python313Packages.pyro-ppl
- python313Packages.pyseries
- python313Packages.pytorch-bench
- python313Packages.pytorch-lightning
- python313Packages.pytorch-memlab
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-msssim
- python313Packages.pytorch-tabnet
- python313Packages.pytorch-tokenizers
- python313Packages.pytorch3d
- python313Packages.pytorchviz
- python313Packages.qpsolvers
- python313Packages.rerun-sdk
- python313Packages.resize-right
- python313Packages.rlcard
- python313Packages.roma
- python313Packages.rotary-embedding-torch
- python313Packages.safetensors
- python313Packages.sam2
- python313Packages.scikit-bio
- python313Packages.scikit-survival
- python313Packages.shap
- python313Packages.silero-vad
- python313Packages.skorch
- python313Packages.slicer
- python313Packages.snorkel
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-loggers
- python313Packages.spacy-lookups-data
- python313Packages.spacy-transformers
- python313Packages.speechbrain
- python313Packages.speechrecognition
- python313Packages.stable-baselines3
- python313Packages.stanza
- python313Packages.staticvectors
- python313Packages.syne-tune
- python313Packages.tables
- python313Packages.tami4edgeapi
- python313Packages.tensorboardx
- python313Packages.tensordict
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tianshou
- python313Packages.tilelang
- python313Packages.timm
- python313Packages.tinygrad
- python313Packages.torch (python313Packages.torch-no-triton, python313Packages.torchWithoutCuda, python313Packages.torchWithoutRocm)
- python313Packages.torch-audiomentations
- python313Packages.torch-c-dlpack-ext
- python313Packages.torch-cluster
- python313Packages.torch-einops-utils
- python313Packages.torch-ema
- python313Packages.torch-geometric
- python313Packages.torch-pitch-shift
- python313Packages.torch-tb-profiler
- python313Packages.torchWithVulkan
- python313Packages.torchao
- python313Packages.torchaudio
- python313Packages.torchbench
- python313Packages.torchcodec
- python313Packages.torchcrepe
- python313Packages.torchdata
- python313Packages.torchdiffeq
- python313Packages.torchinfo
- python313Packages.torchlibrosa
- python313Packages.torchmetrics
- python313Packages.torchprofile
- python313Packages.torchsde
- python313Packages.torchsummary
- python313Packages.torchtnt
- python313Packages.torchtune
- python313Packages.torchvision
- python313Packages.trainer
- python313Packages.transformers
- python313Packages.translatehtml
- python313Packages.treescope
- python313Packages.trl
- python313Packages.ttach
- ultralytics (python313Packages.ultralytics)
- python313Packages.ultralytics-thop
- python313Packages.unstructured-inference
- python313Packages.viser
- python313Packages.wandb
- python313Packages.webdataset
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python314Packages.accelerate
- python314Packages.albumentations
- python314Packages.amd-quark
- python314Packages.anndata
- python314Packages.apptools
- python314Packages.apricot-select
- python314Packages.array-api-compat
- python314Packages.arviz
- python314Packages.arviz-plots
- python314Packages.asteroid-filterbanks
- python314Packages.attacut
- python314Packages.augmax
- python314Packages.ax-platform
- python314Packages.bitsandbytes
- python314Packages.blosc2
- python314Packages.botorch
- python314Packages.captum
- python314Packages.clean-fid
- python314Packages.cleanvision
- python314Packages.clip
- python314Packages.clip-anytorch
- python314Packages.cnvkit
- python314Packages.colbert-ai
- python314Packages.compressai
- python314Packages.compressed-tensors
- python314Packages.corner
- python314Packages.ctranslate2
- python314Packages.curated-transformers
- python314Packages.cvxpy
- python314Packages.dctorch
- python314Packages.deepdish
- python314Packages.deepsearch-toolkit
- python314Packages.detectron2
- python314Packages.diffusers
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.e3nn
- python314Packages.easyocr
- python314Packages.effdet
- python314Packages.einops
- python314Packages.emmiai-noether
- python314Packages.encodec
- python314Packages.envisage
- python314Packages.experiment-utilities
- python314Packages.facenet-pytorch
- python314Packages.fairscale
- python314Packages.faster-whisper
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.fireworks-ai
- python314Packages.flammkuchen
- python314Packages.flash-linear-attention
- python314Packages.flyingsquid
- python314Packages.funsor
- python314Packages.fvcore
- python314Packages.geotorch
- python314Packages.gliner
- python314Packages.gpytorch
- python314Packages.grad-cam
- python314Packages.guidance
- python314Packages.h5io
- python314Packages.heretic-llm
- python314Packages.hoptorch
- python314Packages.hyper-connections
- python314Packages.ignite
- python314Packages.imagededup
- python314Packages.invisible-watermark
- python314Packages.iopath
- python314Packages.jaxopt
- python314Packages.julius
- python314Packages.k-diffusion
- python314Packages.kornia
- python314Packages.kornia-rs
- python314Packages.lacuscore
- python314Packages.lancedb
- python314Packages.langchain-fireworks
- python314Packages.layoutparser
- python314Packages.lerobot
- python314Packages.lightning
- python314Packages.linear-operator
- python314Packages.lion-pytorch
- python314Packages.llguidance
- python314Packages.local-attention
- python314Packages.lpips
- python314Packages.mace-torch
- python314Packages.manga-ocr
- python314Packages.markitdown
- python314Packages.mayavi
- python314Packages.mdtraj
- python314Packages.mflux
- python314Packages.mhcflurry
- python314Packages.mim-solvers
- python314Packages.mistral-common
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mne
- python314Packages.monai
- python314Packages.monotonic-alignment-search
- python314Packages.monty
- python314Packages.nianet
- python314Packages.noisereduce
- python314Packages.nvdlfw-inspect
- python314Packages.nvidia-dlprof-pytorch-nvtx
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxscript
- python314Packages.open-clip-torch
- python314Packages.openai-whisper
- python314Packages.opt-einsum-fx
- python314Packages.optiland
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.optuna
- python314Packages.optuna-dashboard
- python314Packages.osqp
- python314Packages.outlines-core
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.pepit
- python314Packages.pettingzoo
- python314Packages.pgmpy
- python314Packages.piano-transcription-inference
- python314Packages.pocket-tts
- python314Packages.pomegranate
- python314Packages.pyannote-audio
- python314Packages.pyannote-pipeline
- python314Packages.pyg-lib
- python314Packages.pylance
- python314Packages.pymoo
- python314Packages.pypasser
- python314Packages.pyro-ppl
- python314Packages.pyseries
- python314Packages.pytorch-bench
- python314Packages.pytorch-lightning
- python314Packages.pytorch-memlab
- python314Packages.pytorch-metric-learning
- python314Packages.pytorch-msssim
- python314Packages.pytorch-tabnet
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch3d
- python314Packages.pytorchviz
- python314Packages.qpsolvers
- python314Packages.rerun-sdk
- python314Packages.resize-right
- python314Packages.rlcard
- python314Packages.roma
- python314Packages.rotary-embedding-torch
- python314Packages.safetensors
- python314Packages.sam2
- python314Packages.scikit-bio
- python314Packages.scikit-survival
- python314Packages.shap
- python314Packages.silero-vad
- python314Packages.skorch
- python314Packages.slicer
- python314Packages.snorkel
- python314Packages.spacy-loggers
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.stable-baselines3
- python314Packages.stanza
- python314Packages.staticvectors
- python314Packages.syne-tune
- python314Packages.tables
- python314Packages.tami4edgeapi
- python314Packages.tensorboardx
- python314Packages.tensordict
- python314Packages.tianshou
- python314Packages.tilelang
- python314Packages.timm
- python314Packages.tinygrad
- python314Packages.torch (python314Packages.torch-no-triton, python314Packages.torchWithoutCuda, python314Packages.torchWithoutRocm)
- python314Packages.torch-audiomentations
- python314Packages.torch-c-dlpack-ext
- python314Packages.torch-cluster
- python314Packages.torch-einops-utils
- python314Packages.torch-ema
- python314Packages.torch-geometric
- python314Packages.torch-pitch-shift
- python314Packages.torch-tb-profiler
- python314Packages.torchWithVulkan
- python314Packages.torchaudio
- python314Packages.torchbench
- python314Packages.torchcodec
- python314Packages.torchcrepe
- python314Packages.torchdata
- python314Packages.torchdiffeq
- python314Packages.torchinfo
- python314Packages.torchlibrosa
- python314Packages.torchmetrics
- python314Packages.torchprofile
- python314Packages.torchsde
- python314Packages.torchsummary
- python314Packages.torchtnt
- python314Packages.torchvision
- python314Packages.trainer
- python314Packages.transformers
- python314Packages.treescope
- python314Packages.trl
- python314Packages.ttach
- python314Packages.ultralytics
- python314Packages.ultralytics-thop
- python314Packages.unstructured-inference
- python314Packages.viser
- python314Packages.wandb
- python314Packages.webdataset
- python314Packages.x-transformers
- python314Packages.xarray-einstats
- rlama
- tocpdf
- whisper-ctranslate2
- witnessme
- wyoming-faster-whisper

---

Error logs: `aarch64-darwin`

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/1r57w6571951yiqbwzxq97kf7d/source/dist /nix/var/nix/b/1r57w6571951yiqbwzxq97kf7d/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/nix/var/nix/b/1r57w6571951yiqbwzxq97kf7d/source
Finished executing pypaBuildPhase
buildPhase completed in 6 minutes 36 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python313Packages.torchmd-net
<pre>tests/test_module.py::test_dummy_train[64-True-transformer]
tests/test_module.py::test_dummy_train[64-True-equivariant-transformer]
tests/test_module.py::test_dummy_train[64-True-tensornet]
tests/test_module.py::test_dummy_train[64-False-graph-network]
tests/test_module.py::test_dummy_train[64-False-transformer]
tests/test_module.py::test_dummy_train[64-False-equivariant-transformer]
tests/test_module.py::test_dummy_train[64-False-tensornet]
  /nix/store/mvh1r2x60nmmmrk1f9gxrql7a2vs252j-python3.13-lightning-2.6.5/lib/python3.13/site-packages/lightning/pytorch/trainer/connectors/data_connector.py:434: The &#x27;test_dataloader&#x27; does not have many workers which may be a bottleneck. Consider increasing the value of the `num_workers` argument` to `num_workers=13` in the `DataLoader` to improve performance.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_module.py::test_dummy_train[32-True-graph-network] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-True-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-True-equivariant-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-True-tensornet] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-graph-network] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-equivariant-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-tensornet] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
==== 8 failed, 1234 passed, 2131 skipped, 302 warnings in 76.88s (0:01:16) =====</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/55vpjrv637rdhaa63hc0i842ii/source/dist /nix/var/nix/b/55vpjrv637rdhaa63hc0i842ii/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/nix/var/nix/b/55vpjrv637rdhaa63hc0i842ii/source
Finished executing pypaBuildPhase
buildPhase completed in 4 minutes 47 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python314Packages.torchmd-net
<pre>tests/test_module.py::test_dummy_train[64-True-transformer]
tests/test_module.py::test_dummy_train[64-True-equivariant-transformer]
tests/test_module.py::test_dummy_train[64-True-tensornet]
tests/test_module.py::test_dummy_train[64-False-graph-network]
tests/test_module.py::test_dummy_train[64-False-transformer]
tests/test_module.py::test_dummy_train[64-False-equivariant-transformer]
tests/test_module.py::test_dummy_train[64-False-tensornet]
  /nix/store/zqm0via7xfa6i1i4i17lhpiwxljvj02k-python3.14-lightning-2.6.5/lib/python3.14/site-packages/lightning/pytorch/trainer/connectors/data_connector.py:434: The &#x27;test_dataloader&#x27; does not have many workers which may be a bottleneck. Consider increasing the value of the `num_workers` argument` to `num_workers=13` in the `DataLoader` to improve performance.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_module.py::test_dummy_train[32-True-graph-network] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-True-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-True-equivariant-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-True-tensornet] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-graph-network] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-equivariant-transformer] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
FAILED tests/test_module.py::test_dummy_train[32-False-tensornet] - NotImplementedError: The operator &#x27;torchmdnet::warp_neighbor_brute_fwd&#x27; is not currently implemented for the MPS device. If you want this op to be considered for addition please comment on https://github.com/pytorch/pytorch/issues/141287 and mention use-case, that resulted in missing op as well as commit hash Unknown. As a temporary fix, you can set the environment variable `PYTORCH_ENABLE_MPS_FALLBACK=1` to use the CPU as a fallback for this op. WARNING: this will be slower than running natively on MPS.
==== 8 failed, 1234 passed, 2131 skipped, 304 warnings in 93.18s (0:01:33) =====</pre>
