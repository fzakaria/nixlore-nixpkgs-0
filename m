From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: cleanup dependencies
Date: Thu, 02 Jul 2026 22:02:00 +0000
Message-ID: <536976.c4870820401@nixpkgs.nixlore.dev>
In-Reply-To: <536976@nixpkgs.nixlore.dev>
References: <536976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536976#issuecomment-4870820401
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536976`
Commit: `2d8d125a4e70214dc2b6ede4982483442c64e949`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 24 packages failed to build:

- frigate
- opensplatWithRocm
- python313Packages.gradio
- python313Packages.open-clip-torch
- python313Packages.pyannote-audio
- python313Packages.pytorch-pfn-extras
- python313Packages.skrl
- python313Packages.smolagents
- python313Packages.stable-baselines3
- python313Packages.torch-audiomentations
- python313Packages.torchtitan
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.gradio
- python314Packages.open-clip-torch
- python314Packages.pyannote-audio
- python314Packages.pytorch-pfn-extras
- python314Packages.smolagents
- python314Packages.torch-audiomentations
- python314Packages.torchtitan
- python314Packages.txtai
- python314Packages.whisperx
- rembg
- whisper-ctranslate2

  :white_check_mark: 598 packages built:

- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- backgroundremover
- calibre
- contact
- convertx
- crewai (python313Packages.crewai)
- easyocr (python313Packages.easyocr)
- exo
- heretic (python313Packages.heretic-llm)
- hns
- lacus
- libretranslate (python313Packages.libretranslate)
- markitdown-mcp
- meshtastic
- minari (python313Packages.minari)
- mokuro
- music-assistant
- newelle
- obliteratus
- open-webui
- openai-whisper (python313Packages.openai-whisper)
- openllm
- opensplat
- opensplatWithCuda
- optiland
- owocr
- pianotrans
- piper-tts
- pocket-tts (python313Packages.pocket-tts)
- python313Packages.accelerate
- python313Packages.albumentations
- python313Packages.ale-py
- python313Packages.amd-aiter
- python313Packages.amd-quark
- python313Packages.anndata
- python313Packages.apptools
- python313Packages.apricot-select
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.array-api-compat
- python313Packages.array-record
- python313Packages.arviz
- python313Packages.arviz-plots
- python313Packages.asteroid-filterbanks
- python313Packages.attacut
- python313Packages.augmax
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.beat-this
- python313Packages.bitsandbytes
- python313Packages.blosc2
- python313Packages.botorch
- python313Packages.brax
- python313Packages.captum
- python313Packages.clean-fid
- python313Packages.cleanlab
- python313Packages.cleanvision
- python313Packages.clip
- python313Packages.clip-anytorch
- python313Packages.cltk
- python313Packages.clu
- python313Packages.cnvkit
- python313Packages.colbert-ai
- python313Packages.compressai
- python313Packages.compressed-tensors
- python313Packages.corner
- python313Packages.ctranslate2
- python313Packages.curated-transformers
- python313Packages.cut-cross-entropy
- python313Packages.cvxpy
- python313Packages.daft
- python313Packages.dctorch
- python313Packages.deepdish
- python313Packages.deepface
- python313Packages.deepsearch-toolkit
- python313Packages.deepwave
- python313Packages.detectron2
- python313Packages.diffusers
- python313Packages.distrax
- python313Packages.dm-control
- python313Packages.dm-sonnet
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.e3nn
- python313Packages.edward
- python313Packages.effdet
- python313Packages.einops
- python313Packages.emmiai-noether
- python313Packages.encodec
- python313Packages.envisage
- python313Packages.etils
- python313Packages.evosax
- python313Packages.executorch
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
- python313Packages.flash-attn-4
- python313Packages.flash-linear-attention
- python313Packages.flax
- python313Packages.flowjax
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
- python313Packages.gymnasium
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
- python313Packages.keras
- python313Packages.kokoro
- python313Packages.kornia
- python313Packages.kornia-rs
- python313Packages.lacuscore
- python313Packages.lancedb
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.layoutparser
- python313Packages.lerobot
- python313Packages.lightning
- python313Packages.linear-operator
- python313Packages.lion-pytorch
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
- python313Packages.llguidance
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.local-attention
- python313Packages.lpips
- python313Packages.mace-torch
- python313Packages.manga-ocr
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.mayavi
- python313Packages.mdtraj
- python313Packages.meshtastic
- python313Packages.mflux
- python313Packages.mhcflurry
- python313Packages.mim-solvers
- python313Packages.mistral-common
- python313Packages.mlcroissant
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mne
- python313Packages.monai
- python313Packages.monotonic-alignment-search
- python313Packages.monty
- python313Packages.mtcnn
- python313Packages.mujoco
- python313Packages.mujoco-mjx
- python313Packages.muon-optimizer
- python313Packages.nianet
- python313Packages.nnaudio
- python313Packages.noisereduce
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.nvdlfw-inspect
- python313Packages.nvidia-cutlass
- python313Packages.nvidia-dlprof-pytorch-nvtx
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxscript
- python313Packages.openmm-torch
- python313Packages.opt-einsum-fx
- python313Packages.optiland
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.optuna
- python313Packages.optuna-dashboard
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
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
- python313Packages.pyannote-pipeline
- python313Packages.pyg-lib
- python313Packages.pylance
- python313Packages.pymanopt
- python313Packages.pymc
- python313Packages.pymoo
- python313Packages.pypasser
- python313Packages.pyro-ppl
- python313Packages.pyseries
- python313Packages.pytensor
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
- python313Packages.quack-kernels
- python313Packages.qutip
- python313Packages.rerun-sdk
- python313Packages.resize-right
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.rlcard
- python313Packages.roma
- python313Packages.rotary-embedding-torch
- python313Packages.safetensors
- python313Packages.sam2
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.scikit-survival
- python313Packages.sentence-transformers
- python313Packages.shap
- python313Packages.shimmy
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
- python313Packages.stanza
- python313Packages.staticvectors
- python313Packages.stytra
- python313Packages.syne-tune
- python313Packages.tables
- python313Packages.tami4edgeapi
- python313Packages.tensorboardx
- python313Packages.tensordict
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-probability
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tianshou
- python313Packages.tilelang
- python313Packages.timm
- python313Packages.tinygrad
- python313Packages.torch (python313Packages.torchWithoutCuda, python313Packages.torchWithoutRocm)
- python313Packages.torch-c-dlpack-ext
- python313Packages.torch-cluster
- python313Packages.torch-einops-utils
- python313Packages.torch-ema
- python313Packages.torch-geometric
- python313Packages.torch-no-triton
- python313Packages.torch-pitch-shift
- python313Packages.torch-tb-profiler
- python313Packages.torchWithCuda
- python313Packages.torchWithRocm
- python313Packages.torchWithVulkan
- python313Packages.torchao
- python313Packages.torchaudio
- python313Packages.torchbench
- python313Packages.torchcodec
- python313Packages.torchcrepe
- python313Packages.torchdata
- python313Packages.torchdiffeq
- python313Packages.torchinfo
- python313Packages.torchio
- python313Packages.torchlibrosa
- python313Packages.torchmd-net
- python313Packages.torchmetrics
- python313Packages.torchprofile
- python313Packages.torchsde
- python313Packages.torchsnapshot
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
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.viser
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.wandb
- python313Packages.waymax
- python313Packages.webdataset
- python313Packages.x-transformers
- python313Packages.xarray-einstats
- python313Packages.xformers
- python313Packages.xgrammar
- python314Packages.accelerate
- python314Packages.albumentations
- python314Packages.amd-aiter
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
- python314Packages.beat-this
- python314Packages.bitsandbytes
- python314Packages.blosc2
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
- python314Packages.crewai
- python314Packages.ctranslate2
- python314Packages.curated-transformers
- python314Packages.cut-cross-entropy
- python314Packages.cvxpy
- python314Packages.dctorch
- python314Packages.deepdish
- python314Packages.deepsearch-toolkit
- python314Packages.deepwave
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
- python314Packages.flash-attn-4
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
- python314Packages.langchain-huggingface
- python314Packages.layoutparser
- python314Packages.lightning
- python314Packages.linear-operator
- python314Packages.lion-pytorch
- python314Packages.llguidance
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.local-attention
- python314Packages.lpips
- python314Packages.mace-torch
- python314Packages.manga-ocr
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.mayavi
- python314Packages.mdtraj
- python314Packages.meshtastic
- python314Packages.mflux
- python314Packages.mhcflurry
- python314Packages.mim-solvers
- python314Packages.mistral-common
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.mne
- python314Packages.monai
- python314Packages.monotonic-alignment-search
- python314Packages.monty
- python314Packages.muon-optimizer
- python314Packages.nianet
- python314Packages.nnaudio
- python314Packages.noisereduce
- python314Packages.nvdlfw-inspect
- python314Packages.nvidia-cutlass
- python314Packages.nvidia-dlprof-pytorch-nvtx
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxscript
- python314Packages.openai-whisper
- python314Packages.openmm-torch
- python314Packages.opt-einsum-fx
- python314Packages.optiland
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.optuna
- python314Packages.osqp
- python314Packages.outlines-core
- python314Packages.pandantic
- python314Packages.pandas-stubs
- python314Packages.pandera
- python314Packages.pdfplumber
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.pepit
- python314Packages.pgmpy
- python314Packages.piano-transcription-inference
- python314Packages.pocket-tts
- python314Packages.pomegranate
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
- python314Packages.quack-kernels
- python314Packages.qutip
- python314Packages.rerun-sdk
- python314Packages.resize-right
- python314Packages.rlcard
- python314Packages.roma
- python314Packages.rotary-embedding-torch
- python314Packages.safetensors
- python314Packages.sam2
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.scikit-survival
- python314Packages.sentence-transformers
- python314Packages.shap
- python314Packages.silero-vad
- python314Packages.skorch
- python314Packages.slicer
- python314Packages.snorkel
- python314Packages.spacy-loggers
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.stanza
- python314Packages.staticvectors
- python314Packages.stytra
- python314Packages.tables
- python314Packages.tami4edgeapi
- python314Packages.tensorboardx
- python314Packages.tensordict
- python314Packages.tilelang
- python314Packages.timm
- python314Packages.tinygrad
- python314Packages.torch (python314Packages.torchWithoutCuda, python314Packages.torchWithoutRocm)
- python314Packages.torch-c-dlpack-ext
- python314Packages.torch-cluster
- python314Packages.torch-einops-utils
- python314Packages.torch-ema
- python314Packages.torch-geometric
- python314Packages.torch-no-triton
- python314Packages.torch-pitch-shift
- python314Packages.torch-tb-profiler
- python314Packages.torchWithCuda
- python314Packages.torchWithRocm
- python314Packages.torchWithVulkan
- python314Packages.torchaudio
- python314Packages.torchbench
- python314Packages.torchcodec
- python314Packages.torchcrepe
- python314Packages.torchdata
- python314Packages.torchdiffeq
- python314Packages.torchinfo
- python314Packages.torchio
- python314Packages.torchlibrosa
- python314Packages.torchmd-net
- python314Packages.torchmetrics
- python314Packages.torchprofile
- python314Packages.torchsde
- python314Packages.torchsnapshot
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
- python314Packages.xformers
- python314Packages.xgrammar
- ramalama
- rlama
- tests.home-assistant-components.tami4
- tocpdf
- tts
- unbook
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- witnessme
- wyoming-faster-whisper
- wyoming-piper

---

Error logs: `x86_64-linux`

opensplatWithRocm
<pre>-- Detecting CXX compile features
-- Detecting CXX compile features - done
OpenSplat Version: 1.1.5
-- Found Threads: TRUE
-- The HIP compiler identification is Clang 22.0.0
-- Detecting HIP compiler ABI info
-- Detecting HIP compiler ABI info - done
-- Check for working HIP compiler: /nix/store/cpnyvhclwivczzrzx51zdaq5qw41fsn2-hipClang/bin/clang++ - skipped
-- Detecting HIP compile features
-- Detecting HIP compile features - done
CMake Error at /nix/store/skmyhdprd43jyhbl2zil9v9318ryhzkm-python3.13-torch-2.12.0-dev/share/cmake/Caffe2/public/LoadHIP.cmake:70 (message):
  No GPU arch specified for ROCm build.  Please use PYTORCH_ROCM_ARCH
  environment variable to specify GPU archs to build for.
Call Stack (most recent call first):
  /nix/store/skmyhdprd43jyhbl2zil9v9318ryhzkm-python3.13-torch-2.12.0-dev/share/cmake/Caffe2/Caffe2Config.cmake:74 (include)
  /nix/store/skmyhdprd43jyhbl2zil9v9318ryhzkm-python3.13-torch-2.12.0-dev/share/cmake/Torch/TorchConfig.cmake:62 (find_package)
  CMakeLists.txt:175 (find_package)

-- Configuring incomplete, errors occurred!</pre>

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
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 5 minutes 35 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python313Packages.open-clip-torch
<pre>tests/test_download_pretrained.py:1: in &lt;module&gt;
    import requests
E   ModuleNotFoundError: No module named &#x27;requests&#x27;
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:488
  &lt;frozen importlib._bootstrap&gt;:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

tests/util_test.py:203
  /build/source/tests/util_test.py:203: PytestCollectionWarning: cannot collect test class &#x27;TestWrapper&#x27; because it has a __init__ constructor (from: tests/util_test.py)
    class TestWrapper(torch.nn.Module):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_download_pretrained.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 156 deselected, 3 warnings, 1 error in 2.48s =================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.pytorch-pfn-extras
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_log_report.py:7: in &lt;module&gt;
    import yaml
E   ModuleNotFoundError: No module named &#x27;yaml&#x27;
_ ERROR collecting tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py _
ImportError while importing test module &#x27;/build/source/tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py:8: in &lt;module&gt;
    import yaml
E   ModuleNotFoundError: No module named &#x27;yaml&#x27;
=========================== short test summary info ============================
ERROR tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_log_buffer.py
ERROR tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_log_report.py
ERROR tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
====================== 194 deselected, 3 errors in 2.26s =======================</pre>

python313Packages.skrl
<pre>ERROR tests/agents/torch/test_a2c.py
ERROR tests/agents/torch/test_amp.py
ERROR tests/agents/torch/test_cem.py
ERROR tests/agents/torch/test_ddpg.py
ERROR tests/agents/torch/test_ddqn.py
ERROR tests/agents/torch/test_dqn.py
ERROR tests/agents/torch/test_ppo.py
ERROR tests/agents/torch/test_rpo.py
ERROR tests/agents/torch/test_sac.py
ERROR tests/agents/torch/test_td3.py
ERROR tests/agents/torch/test_trpo.py
ERROR tests/memories/torch/test_base.py
ERROR tests/test_jax_config.py
ERROR tests/test_torch_config.py
ERROR tests/utils/model_instantiators/jax/test_definition.py
ERROR tests/utils/model_instantiators/torch/test_definition.py
ERROR tests/utils/spaces/jax/test_spaces.py
ERROR tests/utils/spaces/torch/test_spaces.py
!!!!!!!!!!!!!!!!!!! Interrupted: 27 errors during collection !!!!!!!!!!!!!!!!!!!
================ 37 deselected, 2 warnings, 27 errors in 1.75s =================</pre>

python313Packages.stable-baselines3
<pre>
self = &lt;stable_baselines3.common.logger.TensorBoardOutputFormat object at 0x7ffbd3b45a90&gt;
folder = &#x27;/build/pytest-of-nixbld/pytest-0/test_set_logger0&#x27;

    def __init__(self, folder: str):
&gt;       assert SummaryWriter is not None, &quot;tensorboard is not installed, you can use `pip install tensorboard` to do so&quot;
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: tensorboard is not installed, you can use `pip install tensorboard` to do so

stable_baselines3/common/logger.py:400: AssertionError
=============================== warnings summary ===============================
../../nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_set_logger - AssertionError: tensorboard is not installed, you can use `pip install tens...
= 1 failed, 626 passed, 38 skipped, 38 deselected, 1 warning in 74.43s (0:01:14) =</pre>

python313Packages.torch-audiomentations
<pre>  /build/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = OneOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

tests/test_random_crop.py::TestRandomCrop::test_crop_larger_cropto
  /build/source/torch_audiomentations/augmentations/random_crop.py:66: UserWarning: audio length less than cropping length
    warnings.warn(&quot;audio length less than cropping length&quot;)

tests/test_some_of.py::TestSomeOf::test_some_of_without_specifying_output_type
  /build/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = SomeOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_config.py::TestFromConfig::test_from_yaml - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
FAILED tests/test_config.py::TestFromConfig::test_from_yaml_compose - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
===== 2 failed, 83 passed, 13 skipped, 15 deselected, 45 warnings in 3.42s =====</pre>

python313Packages.torchtitan
<pre>    from torch.testing._internal.distributed._tensor.common_dtensor import (
/nix/store/gaha14ps5csm7925b4z1zawzfhmbwgiy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/testing/_internal/distributed/_tensor/common_dtensor.py:54: in &lt;module&gt;
    from torch.testing._internal.common_distributed import (
/nix/store/gaha14ps5csm7925b4z1zawzfhmbwgiy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/testing/_internal/common_distributed.py:31: in &lt;module&gt;
    import torch._dynamo.test_case
/nix/store/gaha14ps5csm7925b4z1zawzfhmbwgiy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/_dynamo/test_case.py:26: in &lt;module&gt;
    from torch.testing._internal.common_utils import (  # type: ignore[attr-defined]
/nix/store/gaha14ps5csm7925b4z1zawzfhmbwgiy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/testing/_internal/common_utils.py:58: in &lt;module&gt;
    import expecttest
E   ModuleNotFoundError: No module named &#x27;expecttest&#x27;
=============================== warnings summary ===============================
../../nix/store/gaha14ps5csm7925b4z1zawzfhmbwgiy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/jit/_script.py:365: 14 warnings
  /nix/store/gaha14ps5csm7925b4z1zawzfhmbwgiy-python3.13-torch-2.12.0/lib/python3.13/site-packages/torch/jit/_script.py:365: DeprecationWarning: `torch.jit.script_method` is deprecated. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/unit_tests/test_parallel_dims.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 1 deselected, 14 warnings, 1 error in 2.66s ==================</pre>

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
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 5 minutes 34 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python314Packages.open-clip-torch
<pre>tests/test_download_pretrained.py:1: in &lt;module&gt;
    import requests
E   ModuleNotFoundError: No module named &#x27;requests&#x27;
=============================== warnings summary ===============================
&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

&lt;frozen importlib._bootstrap&gt;:491
  &lt;frozen importlib._bootstrap&gt;:491: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

tests/util_test.py:203
  /build/source/tests/util_test.py:203: PytestCollectionWarning: cannot collect test class &#x27;TestWrapper&#x27; because it has a __init__ constructor (from: tests/util_test.py)
    class TestWrapper(torch.nn.Module):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_download_pretrained.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 156 deselected, 3 warnings, 1 error in 2.25s =================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.pytorch-pfn-extras
<pre>           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_log_report.py:7: in &lt;module&gt;
    import yaml
E   ModuleNotFoundError: No module named &#x27;yaml&#x27;
_ ERROR collecting tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py _
ImportError while importing test module &#x27;/build/source/tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py&#x27;.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/python3.14/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py:8: in &lt;module&gt;
    import yaml
E   ModuleNotFoundError: No module named &#x27;yaml&#x27;
=========================== short test summary info ============================
ERROR tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_log_buffer.py
ERROR tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_log_report.py
ERROR tests/pytorch_pfn_extras_tests/training_tests/extensions_tests/test_profile_report.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
====================== 199 deselected, 3 errors in 2.14s =======================</pre>

python314Packages.torch-audiomentations
<pre>  /build/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = OneOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

tests/test_random_crop.py::TestRandomCrop::test_crop_larger_cropto
  /build/source/torch_audiomentations/augmentations/random_crop.py:66: UserWarning: audio length less than cropping length
    warnings.warn(&quot;audio length less than cropping length&quot;)

tests/test_some_of.py::TestSomeOf::test_some_of_without_specifying_output_type
  /build/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = SomeOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_config.py::TestFromConfig::test_from_yaml - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
FAILED tests/test_config.py::TestFromConfig::test_from_yaml_compose - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
===== 2 failed, 83 passed, 13 skipped, 15 deselected, 45 warnings in 3.49s =====</pre>

python314Packages.torchtitan
<pre>    from torch.testing._internal.distributed._tensor.common_dtensor import (
/nix/store/v6rlyif9vxslal7z81n8dif6s8b5m0rp-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/testing/_internal/distributed/_tensor/common_dtensor.py:54: in &lt;module&gt;
    from torch.testing._internal.common_distributed import (
/nix/store/v6rlyif9vxslal7z81n8dif6s8b5m0rp-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/testing/_internal/common_distributed.py:31: in &lt;module&gt;
    import torch._dynamo.test_case
/nix/store/v6rlyif9vxslal7z81n8dif6s8b5m0rp-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/_dynamo/test_case.py:26: in &lt;module&gt;
    from torch.testing._internal.common_utils import (  # type: ignore[attr-defined]
/nix/store/v6rlyif9vxslal7z81n8dif6s8b5m0rp-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/testing/_internal/common_utils.py:58: in &lt;module&gt;
    import expecttest
E   ModuleNotFoundError: No module named &#x27;expecttest&#x27;
=============================== warnings summary ===============================
../../nix/store/v6rlyif9vxslal7z81n8dif6s8b5m0rp-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:359: 14 warnings
  /nix/store/v6rlyif9vxslal7z81n8dif6s8b5m0rp-python3.14-torch-2.12.0/lib/python3.14/site-packages/torch/jit/_script.py:359: DeprecationWarning: `torch.jit.script_method` is not supported in Python 3.14+ and may break. Please switch to `torch.compile` or `torch.export`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/unit_tests/test_parallel_dims.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 1 deselected, 14 warnings, 1 error in 2.53s ==================</pre>
