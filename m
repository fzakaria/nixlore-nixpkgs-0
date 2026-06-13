From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] huggingface: update
Date: Sat, 13 Jun 2026 15:49:00 +0000
Message-ID: <517274.c4699003557@nixpkgs.nixlore.dev>
In-Reply-To: <517274@nixpkgs.nixlore.dev>
References: <517274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517274#issuecomment-4699003557
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517274`
Commit: `b491517605295c4f85241def0d7881f6842c1844`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 153 packages failed to build:

- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- convertx
- exo
- frigate
- heretic (python313Packages.heretic-llm)
- hns
- lacus
- libretranslate (python313Packages.libretranslate)
- markitdown-mcp
- mokuro
- newelle
- obliteratus
- open-webui
- openllm
- owocr
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cleanlab
- python313Packages.cltk
- python313Packages.colbert-ai
- python313Packages.compressed-tensors
- python313Packages.ctranslate2
- python313Packages.daft
- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.executorch
- python313Packages.faster-whisper
- python313Packages.fireworks-ai
- python313Packages.flash-linear-attention
- python313Packages.gliner
- python313Packages.gradio
- python313Packages.guidance
- python313Packages.k-diffusion
- python313Packages.kokoro
- python313Packages.lacuscore
- python313Packages.langchain-fireworks
- python313Packages.langchain-huggingface
- python313Packages.lerobot
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-node-parser-docling
- python313Packages.llguidance
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manga-ocr
- python313Packages.manifest-ml
- python313Packages.markitdown
- python313Packages.mflux
- python313Packages.mistral-common
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.open-clip-torch
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.pypasser
- python313Packages.pytorch-tokenizers
- python313Packages.sentence-transformers
- python313Packages.skorch
- python313Packages.smolagents
- python313Packages.spacy-transformers
- python313Packages.speechrecognition
- python313Packages.stanza
- python313Packages.tami4edgeapi
- python313Packages.tinygrad
- python313Packages.torchao
- python313Packages.torchinfo
- python313Packages.torchtitan
- python313Packages.torchtune
- python313Packages.transformers
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.vqgan-jax
- whisperx (python313Packages.whisperx)
- python313Packages.xformers
- python313Packages.xgrammar
- python314Packages.accelerate
- python314Packages.colbert-ai
- python314Packages.compressed-tensors
- python314Packages.ctranslate2
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.faster-whisper
- python314Packages.fireworks-ai
- python314Packages.flash-linear-attention
- python314Packages.gliner
- python314Packages.gradio
- python314Packages.guidance
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.lacuscore
- python314Packages.langchain-fireworks
- python314Packages.langchain-huggingface
- python314Packages.llguidance
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manga-ocr
- python314Packages.manifest-ml
- python314Packages.markitdown
- python314Packages.mflux
- python314Packages.mistral-common
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.open-clip-torch
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.outlines-core
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.pypasser
- python314Packages.pytorch-tokenizers
- python314Packages.sentence-transformers
- python314Packages.skorch
- python314Packages.smolagents
- python314Packages.speechrecognition
- python314Packages.stanza
- python314Packages.tami4edgeapi
- python314Packages.tinygrad
- python314Packages.torchinfo
- python314Packages.torchtitan
- python314Packages.transformers
- python314Packages.trl
- python314Packages.txtai
- python314Packages.unstructured-inference
- python314Packages.whisperx
- python314Packages.xformers
- python314Packages.xgrammar
- ramalama
- rembg
- rlama
- tests.home-assistant-components.tami4
- tts
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-faster-whisper

  :white_check_mark: 126 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-browser
- aider-chat-with-playwright
- babeldoc
- crewai (python313Packages.crewai)
- datatrove
- gpt-cli
- immich-machine-learning
- litellm
- minari (python313Packages.minari)
- pocket-tts (python313Packages.pocket-tts)
- python313Packages.amd-quark
- python313Packages.argilla
- python313Packages.banks
- python313Packages.chromadb
- python313Packages.cleanvision
- python313Packages.clu
- python313Packages.cohere
- python313Packages.curated-transformers
- python313Packages.datasets
- python313Packages.datasets_3
- python313Packages.diffusers
- python313Packages.dm-sonnet
- python313Packages.effdet
- python313Packages.emmiai-noether
- python313Packages.evaluate
- python313Packages.fastembed
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.hf-xet
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub_0
- python313Packages.kagglehub
- python313Packages.kernels
- python313Packages.kserve-storage
- python313Packages.langchain-chroma
- python313Packages.langchain-mistralai
- python313Packages.lida
- python313Packages.litellm
- python313Packages.llama-cloud
- python313Packages.llama-cpp-python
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
- python313Packages.llm-command-r
- python313Packages.llm-gguf
- python313Packages.llmx
- python313Packages.paddleocr
- python313Packages.paddlex
- python313Packages.pyannote-audio
- python313Packages.spacy-curated-transformers
- python313Packages.speechbrain
- python313Packages.staticvectors
- python313Packages.syne-tune
- python313Packages.tensorflow-datasets
- python313Packages.timm
- python313Packages.tokenizers
- python313Packages.torchdata
- python314Packages.amd-quark
- python314Packages.argilla
- python314Packages.banks
- python314Packages.chromadb
- python314Packages.cleanvision
- python314Packages.cohere
- python314Packages.crewai
- python314Packages.curated-transformers
- python314Packages.datasets
- python314Packages.datasets_3
- python314Packages.diffusers
- python314Packages.effdet
- python314Packages.emmiai-noether
- python314Packages.evaluate
- python314Packages.fastembed
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.hf-xet
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub_0
- python314Packages.kagglehub
- python314Packages.kernels
- python314Packages.kserve-storage
- python314Packages.langchain-chroma
- python314Packages.langchain-mistralai
- python314Packages.lida
- python314Packages.litellm
- python314Packages.llama-cpp-python
- python314Packages.llm-command-r
- python314Packages.llm-gguf
- python314Packages.llmx
- python314Packages.paddlex
- python314Packages.pocket-tts
- python314Packages.pyannote-audio
- python314Packages.speechbrain
- python314Packages.staticvectors
- python314Packages.syne-tune
- python314Packages.timm
- python314Packages.tokenizers
- python314Packages.torchdata
- rclip
- seagoat
- shell-gpt
- tandoor-recipes

---

python313Packages.transformers
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/3bcakkkwnaim33p82zrp1vybynd2k90i-python3.13-transformers-5.12.0/lib/python3.13/site-packages/transformers/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import dependency_versions_check
  File &quot;/nix/store/3bcakkkwnaim33p82zrp1vybynd2k90i-python3.13-transformers-5.12.0/lib/python3.13/site-packages/transformers/dependency_versions_check.py&quot;, line 56, in &lt;module&gt;
    require_version_core(deps[pkg])
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/nix/store/3bcakkkwnaim33p82zrp1vybynd2k90i-python3.13-transformers-5.12.0/lib/python3.13/site-packages/transformers/utils/versions.py&quot;, line 116, in require_version_core
    return require_version(requirement, hint)
  File &quot;/nix/store/3bcakkkwnaim33p82zrp1vybynd2k90i-python3.13-transformers-5.12.0/lib/python3.13/site-packages/transformers/utils/versions.py&quot;, line 110, in require_version
    _compare_versions(op, got_ver, want_ver, requirement, pkg, hint)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3bcakkkwnaim33p82zrp1vybynd2k90i-python3.13-transformers-5.12.0/lib/python3.13/site-packages/transformers/utils/versions.py&quot;, line 43, in _compare_versions
    raise ImportError(
        f&quot;{requirement} is required for a normal functioning of this module, but found {pkg}=={got_ver}.{hint}&quot;
    )
ImportError: tokenizers&gt;=0.22.0,&lt;=0.23.0 is required for a normal functioning of this module, but found tokenizers==0.23.1.
Try: `pip install transformers -U` or `pip install -e &#x27;.[dev]&#x27;` if you&#x27;re working with git main</pre>

python314Packages.transformers
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/ccair9b2jl0mxb3qnyk5csx20xywlj10-python3.14-transformers-5.12.0/lib/python3.14/site-packages/transformers/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import dependency_versions_check
  File &quot;/nix/store/ccair9b2jl0mxb3qnyk5csx20xywlj10-python3.14-transformers-5.12.0/lib/python3.14/site-packages/transformers/dependency_versions_check.py&quot;, line 56, in &lt;module&gt;
    require_version_core(deps[pkg])
    ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File &quot;/nix/store/ccair9b2jl0mxb3qnyk5csx20xywlj10-python3.14-transformers-5.12.0/lib/python3.14/site-packages/transformers/utils/versions.py&quot;, line 116, in require_version_core
    return require_version(requirement, hint)
  File &quot;/nix/store/ccair9b2jl0mxb3qnyk5csx20xywlj10-python3.14-transformers-5.12.0/lib/python3.14/site-packages/transformers/utils/versions.py&quot;, line 110, in require_version
    _compare_versions(op, got_ver, want_ver, requirement, pkg, hint)
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ccair9b2jl0mxb3qnyk5csx20xywlj10-python3.14-transformers-5.12.0/lib/python3.14/site-packages/transformers/utils/versions.py&quot;, line 43, in _compare_versions
    raise ImportError(
        f&quot;{requirement} is required for a normal functioning of this module, but found {pkg}=={got_ver}.{hint}&quot;
    )
ImportError: tokenizers&gt;=0.22.0,&lt;=0.23.0 is required for a normal functioning of this module, but found tokenizers==0.23.1.
Try: `pip install transformers -U` or `pip install -e &#x27;.[dev]&#x27;` if you&#x27;re working with git main</pre>
