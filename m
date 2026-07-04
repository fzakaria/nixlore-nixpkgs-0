From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: cleanup dependencies
Date: Sat, 04 Jul 2026 17:51:48 +0000
Message-ID: <536976.c4883292238@nixpkgs.nixlore.dev>
In-Reply-To: <536976@nixpkgs.nixlore.dev>
References: <536976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536976#issuecomment-4883292238
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536976`
Commit: `f6028dfc31ad900ff298299d0ac979161c5b5689`

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- optiland
- python313Packages.lancedb
- python313Packages.mayavi
- python313Packages.open-clip-torch
- python313Packages.pyannote-audio
- python313Packages.pylance
- python313Packages.stable-baselines3
- python313Packages.stytra
- python313Packages.tilelang
- python313Packages.torch-audiomentations
- whisperx (python313Packages.whisperx)
- python314Packages.mayavi
- python314Packages.open-clip-torch
- python314Packages.pyannote-audio
- python314Packages.stable-baselines3
- python314Packages.stytra
- python314Packages.tilelang
- python314Packages.torch-audiomentations
- python314Packages.whisperx
- whisper-ctranslate2

  :white_check_mark: 491 packages built:

- backgroundremover
- easyocr (python313Packages.easyocr)
- exo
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
- python313Packages.beat-this
- python313Packages.bitsandbytes
- python313Packages.blosc2
- python313Packages.captum
- python313Packages.clean-fid
- python313Packages.cleanvision
- python313Packages.clip
- python313Packages.clip-anytorch
- python313Packages.cltk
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
- python313Packages.gradio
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
- python313Packages.langchain-fireworks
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
- python313Packages.lm-eval
- python313Packages.local-attention
- python313Packages.lpips
- python313Packages.mace-torch
- python313Packages.manga-ocr
- python313Packages.markitdown
- python313Packages.mdtraj
- python313Packages.mflux
- python313Packages.mhcflurry
- python313Packages.mim-solvers
- python313Packages.mistral-common
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.mne
- python313Packages.monai
- python313Packages.monotonic-alignment-search
- python313Packages.monty
- python313Packages.muon-optimizer
- python313Packages.nianet
- python313Packages.nnaudio
- python313Packages.noisereduce
- python313Packages.nvdlfw-inspect
- python313Packages.nvidia-dlprof-pytorch-nvtx
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxscript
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
- python313Packages.pyannote-pipeline
- python313Packages.pyg-lib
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
- python313Packages.smolagents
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
- python313Packages.tables
- python313Packages.tami4edgeapi
- python313Packages.tensorboardx
- python313Packages.tensordict
- python313Packages.textacy
- python313Packages.textnets
- python313Packages.tianshou
- python313Packages.timm
- python313Packages.tinygrad
- python313Packages.torch (python313Packages.torch-no-triton, python313Packages.torchWithoutCuda, python313Packages.torchWithoutRocm)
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
- python313Packages.torchmd-net
- python313Packages.torchmetrics
- python313Packages.torchprofile
- python313Packages.torchsde
- python313Packages.torchsummary
- python313Packages.torchtnt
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
- python313Packages.xgrammar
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
- python314Packages.gradio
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
- python314Packages.lm-eval
- python314Packages.local-attention
- python314Packages.lpips
- python314Packages.mace-torch
- python314Packages.manga-ocr
- python314Packages.markitdown
- python314Packages.mdtraj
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
- python314Packages.nvidia-dlprof-pytorch-nvtx
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxscript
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
- python314Packages.smolagents
- python314Packages.snorkel
- python314Packages.spacy-loggers
- python314Packages.speechbrain
- python314Packages.speechrecognition
- python314Packages.stanza
- python314Packages.staticvectors
- python314Packages.tables
- python314Packages.tami4edgeapi
- python314Packages.tensorboardx
- python314Packages.tensordict
- python314Packages.tianshou
- python314Packages.timm
- python314Packages.tinygrad
- python314Packages.torch (python314Packages.torch-no-triton, python314Packages.torchWithoutCuda, python314Packages.torchWithoutRocm)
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
- python314Packages.torchmd-net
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
- python314Packages.xgrammar
- ramalama
- rembg
- rlama
- tocpdf
- tts
- unstructured-api
- witnessme
- wyoming-faster-whisper

---

Error logs: `aarch64-darwin`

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
  /nix/var/nix/builds/nix-87872-3226603091/source/tests/util_test.py:203: PytestCollectionWarning: cannot collect test class &#x27;TestWrapper&#x27; because it has a __init__ constructor (from: tests/util_test.py)
    class TestWrapper(torch.nn.Module):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_download_pretrained.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 156 deselected, 3 warnings, 1 error in 2.36s =================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.pylance
<pre>python/tests/test_vector_index.py::test_torch_index_with_nans[V3]
  /nix/store/q8fliyfkdxy1ylqrb3mrar90y3j0kr5q-python3.13-pylance-8.0.0/lib/python3.13/site-packages/lance/torch/data.py:111: UserWarning: The given NumPy array is not writable, and PyTorch does not support non-writable tensors. This means writing to this tensor will result in undefined behavior. You may want to copy the array to protect its data or make it writable before converting it to a tensor. This type of warning will be suppressed for the rest of this program. (Triggered internally at /nix/var/nix/builds/nix-99151-2235964247/pytorch/torch/csrc/utils/tensor_numpy.cpp:219.)
    return torch.from_numpy(nparr)

python/tests/torch_tests/test_data.py::test_sample_batches
  /nix/store/q8fliyfkdxy1ylqrb3mrar90y3j0kr5q-python3.13-pylance-8.0.0/lib/python3.13/site-packages/lance/sampler.py:570: UserWarning: with_row_id is not supported for ShardedBatchSampler
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test_vector_index.py::test_torch_index_with_nans[V3] - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED test_vector_index.py::test_torch_index_with_nans[Legacy] - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED test_vector_index.py::test_index_with_no_centroid_movement - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED test_vector_index.py::test_index_cast_centroids - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED torch_tests/test_bench_utils.py::test_ground_truth - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED torch_tests/test_distance.py::test_cosine_distance - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED torch_tests/test_distance.py::test_pairwise_cosine - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED torch_tests/test_distance.py::test_l2_distance - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
FAILED torch_tests/test_distance.py::test_l2_distance_f16_bf16_cpu - torch._inductor.exc.InductorError: ImportError: dlopen(/nix/var/nix/builds/...
= 9 failed, 1034 passed, 501 skipped, 23 deselected, 6 warnings in 95.03s (0:01:35) =</pre>

python313Packages.stable-baselines3
<pre>
self = &lt;stable_baselines3.common.logger.TensorBoardOutputFormat object at 0x10c2a9a90&gt;
folder = &#x27;/nix/var/nix/builds/nix-71250-3205039178/pytest-of-_nixbld10/pytest-0/test_set_logger0&#x27;

    def __init__(self, folder: str):
&gt;       assert SummaryWriter is not None, &quot;tensorboard is not installed, you can use `pip install tensorboard` to do so&quot;
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: tensorboard is not installed, you can use `pip install tensorboard` to do so

stable_baselines3/common/logger.py:400: AssertionError
=============================== warnings summary ===============================
../../../../../store/6i826d1pxfkzc3gslakz54d091iflir9-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434
  /nix/store/6i826d1pxfkzc3gslakz54d091iflir9-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_set_logger - AssertionError: tensorboard is not installed, you can use `pip install tens...
= 1 failed, 622 passed, 37 skipped, 43 deselected, 1 warning in 77.22s (0:01:17) =</pre>

python313Packages.tilelang
<pre>-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using TVM source: /nix/var/nix/builds/nix-71266-3274346112/source/3rdparty/tvm
-- Found Python3: /nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 (found version &quot;3.13.13&quot;) found components: Interpreter
-- Find Z3 in path: /nix/store/p8vzswz5dag31ihm2wfli8kq8p0an4r2-z3-4.16.0-python/lib/python3.13/site-packages/z3
CMake Error at cmake/pypi-z3/FindZ3.cmake:49 (message):
  Failed to normalize Z3 install name for
  /nix/var/nix/builds/nix-71266-3274346112/source/build/lib/libz3.dylib
Call Stack (most recent call first):
  CMakeLists.txt:463 (find_package)

-- Configuring incomplete, errors occurred!

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.torch-audiomentations
<pre>  /nix/var/nix/builds/nix-87932-402707765/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = OneOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

tests/test_random_crop.py::TestRandomCrop::test_crop_larger_cropto
  /nix/var/nix/builds/nix-87932-402707765/source/torch_audiomentations/augmentations/random_crop.py:66: UserWarning: audio length less than cropping length
    warnings.warn(&quot;audio length less than cropping length&quot;)

tests/test_some_of.py::TestSomeOf::test_some_of_without_specifying_output_type
  /nix/var/nix/builds/nix-87932-402707765/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = SomeOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_config.py::TestFromConfig::test_from_yaml - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
FAILED tests/test_config.py::TestFromConfig::test_from_yaml_compose - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
===== 2 failed, 83 passed, 13 skipped, 15 deselected, 45 warnings in 3.17s =====</pre>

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
  /nix/var/nix/builds/nix-87936-1262414125/source/tests/util_test.py:203: PytestCollectionWarning: cannot collect test class &#x27;TestWrapper&#x27; because it has a __init__ constructor (from: tests/util_test.py)
    class TestWrapper(torch.nn.Module):

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_download_pretrained.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 156 deselected, 3 warnings, 1 error in 1.80s =================
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.stable-baselines3
<pre>
self = &lt;stable_baselines3.common.logger.TensorBoardOutputFormat object at 0x16e01e270&gt;
folder = &#x27;/nix/var/nix/builds/nix-88251-1504486705/pytest-of-_nixbld12/pytest-0/test_set_logger0&#x27;

    def __init__(self, folder: str):
&gt;       assert SummaryWriter is not None, &quot;tensorboard is not installed, you can use `pip install tensorboard` to do so&quot;
               ^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: tensorboard is not installed, you can use `pip install tensorboard` to do so

stable_baselines3/common/logger.py:400: AssertionError
=============================== warnings summary ===============================
../../../../../store/6pmaiy4xlc5w4bq4djzjmy8zg5x1r2m0-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434
  /nix/store/6pmaiy4xlc5w4bq4djzjmy8zg5x1r2m0-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/config/__init__.py:1434: PytestConfigWarning: Unknown config option: env

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_logger.py::test_set_logger - AssertionError: tensorboard is not installed, you can use `pip install tens...
===== 1 failed, 622 passed, 37 skipped, 43 deselected, 1 warning in 54.60s =====</pre>

python314Packages.tilelang
<pre>-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Using TVM source: /nix/var/nix/builds/nix-72472-2417623694/source/3rdparty/tvm
-- Found Python3: /nix/store/bz7r3a1x3xby7ilac2ngzwr0szf3yzxc-python3-3.14.4/bin/python3.14 (found version &quot;3.14.4&quot;) found components: Interpreter
-- Find Z3 in path: /nix/store/01b0dv6rk5p0mdjv2azn7r0j57b5j2wx-z3-4.16.0-python/lib/python3.14/site-packages/z3
CMake Error at cmake/pypi-z3/FindZ3.cmake:49 (message):
  Failed to normalize Z3 install name for
  /nix/var/nix/builds/nix-72472-2417623694/source/build/lib/libz3.dylib
Call Stack (most recent call first):
  CMakeLists.txt:463 (find_package)

-- Configuring incomplete, errors occurred!

*** CMake configuration failed

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.torch-audiomentations
<pre>  /nix/var/nix/builds/nix-89615-1276764958/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = OneOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

tests/test_random_crop.py::TestRandomCrop::test_crop_larger_cropto
  /nix/var/nix/builds/nix-89615-1276764958/source/torch_audiomentations/augmentations/random_crop.py:66: UserWarning: audio length less than cropping length
    warnings.warn(&quot;audio length less than cropping length&quot;)

tests/test_some_of.py::TestSomeOf::test_some_of_without_specifying_output_type
  /nix/var/nix/builds/nix-89615-1276764958/source/torch_audiomentations/core/composition.py:42: FutureWarning: Transforms now expect an `output_type` argument that currently defaults to &#x27;tensor&#x27;, will default to &#x27;dict&#x27; in v0.12, and will be removed in v0.13. Make sure to update your code to something like:
    &gt;&gt;&gt; augment = SomeOf(..., output_type=&#x27;dict&#x27;)
    &gt;&gt;&gt; augmented_samples = augment(samples).samples
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_config.py::TestFromConfig::test_from_yaml - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
FAILED tests/test_config.py::TestFromConfig::test_from_yaml_compose - ImportError: PyYAML package is needed by `from_yaml`: please install it first.
===== 2 failed, 83 passed, 13 skipped, 15 deselected, 45 warnings in 2.91s =====</pre>
