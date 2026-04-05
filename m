From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.hf-xet: 1.4.2 -> 1.4.3; python3Packages.huggingface-hub: 1.5.0 -> 1.8.0; python3Packages.transformers: 5.3.0 -> 5.5.0
Date: Sun, 05 Apr 2026 23:27:33 +0000
Message-ID: <504839.c4189716804@nixpkgs.nixlore.dev>
In-Reply-To: <504839@nixpkgs.nixlore.dev>
References: <504839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504839#issuecomment-4189716804
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504839`
Commit: `57f871e0b619565adf00ffd67eb12fe820d8e031`

---
### `x86_64-linux`

  :x: 126 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- exo
- exo.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- open-webui
- open-webui.dist
- openllm
- openllm.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.cleanlab
- python313Packages.cleanlab.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.torchao
- python313Packages.torchao.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.accelerate
- python314Packages.accelerate.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.peacasso
- python314Packages.peacasso.dist
- python314Packages.peft
- python314Packages.peft.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.stanza
- python314Packages.stanza.dist
- python314Packages.trl
- python314Packages.trl.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- ramalama
- ramalama.dist
- tts
- tts.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

  :white_check_mark: 377 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- babeldoc
- babeldoc.dist
- convertx
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- datatrove
- datatrove.dist
- frigate
- gpt-cli
- gpt-cli.dist
- hns
- hns.dist
- immich-machine-learning
- immich-machine-learning.dist
- lacus
- lacus.dist
- litellm
- litellm.dist
- markitdown-mcp
- markitdown-mcp.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- mokuro
- mokuro.dist
- newelle
- owocr
- owocr.dist
- pocket-tts (python313Packages.pocket-tts)
- pocket-tts.dist (python313Packages.pocket-tts.dist)
- python313Packages.amd-quark
- python313Packages.amd-quark.dist
- python313Packages.argilla
- python313Packages.argilla.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.chromadb
- python313Packages.chromadb.dist
- python313Packages.cleanvision
- python313Packages.cleanvision.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.cohere
- python313Packages.cohere.dist
- python313Packages.colbert-ai
- python313Packages.colbert-ai.dist
- python313Packages.compressed-tensors
- python313Packages.compressed-tensors.dist
- python313Packages.ctranslate2
- python313Packages.ctranslate2.dist
- python313Packages.curated-transformers
- python313Packages.curated-transformers.dist
- python313Packages.datasets
- python313Packages.datasets.dist
- python313Packages.deepsearch-toolkit
- python313Packages.deepsearch-toolkit.dist
- python313Packages.diffusers
- python313Packages.diffusers.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.docling-core
- python313Packages.docling-core.dist
- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.evaluate
- python313Packages.evaluate.dist
- python313Packages.fastembed
- python313Packages.fastembed.dist
- python313Packages.faster-whisper
- python313Packages.faster-whisper.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.guidance
- python313Packages.guidance.dist
- python313Packages.hf-xet
- python313Packages.hf-xet.dist
- python313Packages.huggingface-hub
- python313Packages.huggingface-hub.dist
- python313Packages.huggingface-hub_0
- python313Packages.huggingface-hub_0.dist
- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.kernels
- python313Packages.kernels.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.kserve-storage
- python313Packages.kserve-storage.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.langchain-chroma
- python313Packages.langchain-chroma.dist
- python313Packages.langchain-mistralai
- python313Packages.langchain-mistralai.dist
- python313Packages.lida
- python313Packages.lida.dist
- python313Packages.litellm
- python313Packages.litellm.dist
- python313Packages.llama-cloud
- python313Packages.llama-cloud.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-google-genai
- python313Packages.llama-index-embeddings-google-genai.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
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
- python313Packages.llguidance
- python313Packages.llguidance.dist
- python313Packages.llm-command-r
- python313Packages.llm-command-r.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist
- python313Packages.llmx
- python313Packages.llmx.dist
- python313Packages.manga-ocr
- python313Packages.manga-ocr.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.mflux
- python313Packages.mflux.dist
- python313Packages.mistral-common
- python313Packages.mistral-common.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.optimum-onnx.dist
- python313Packages.optimum.dist
- python313Packages.outlines
- python313Packages.outlines-core
- python313Packages.outlines-core.dist
- python313Packages.outlines.dist
- python313Packages.paddleocr
- python313Packages.paddleocr.dist
- python313Packages.paddlex
- python313Packages.paddlex.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python313Packages.skorch
- python313Packages.skorch.dist
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.staticvectors
- python313Packages.staticvectors.dist
- python313Packages.syne-tune
- python313Packages.syne-tune.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.timm
- python313Packages.timm.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.tokenizers
- python313Packages.tokenizers.dist
- python313Packages.torchdata
- python313Packages.torchdata.dist
- python313Packages.torchinfo
- python313Packages.torchinfo.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.transformers
- python313Packages.transformers.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.xformers
- python313Packages.xformers.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- python314Packages.amd-quark
- python314Packages.amd-quark.dist
- python314Packages.argilla
- python314Packages.argilla.dist
- python314Packages.banks
- python314Packages.banks.dist
- python314Packages.chromadb
- python314Packages.chromadb.dist
- python314Packages.cleanvision
- python314Packages.cleanvision.dist
- python314Packages.cohere
- python314Packages.cohere.dist
- python314Packages.colbert-ai
- python314Packages.colbert-ai.dist
- python314Packages.compressed-tensors
- python314Packages.compressed-tensors.dist
- python314Packages.crewai
- python314Packages.crewai.dist
- python314Packages.ctranslate2
- python314Packages.ctranslate2.dist
- python314Packages.curated-transformers
- python314Packages.curated-transformers.dist
- python314Packages.datasets
- python314Packages.datasets.dist
- python314Packages.deepsearch-toolkit
- python314Packages.deepsearch-toolkit.dist
- python314Packages.diffusers
- python314Packages.diffusers.dist
- python314Packages.docling-core
- python314Packages.docling-core.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.evaluate
- python314Packages.evaluate.dist
- python314Packages.fastembed
- python314Packages.fastembed.dist
- python314Packages.faster-whisper
- python314Packages.faster-whisper.dist
- python314Packages.gliner
- python314Packages.gliner.dist
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gradio.dist
- python314Packages.guidance
- python314Packages.guidance.dist
- python314Packages.hf-xet
- python314Packages.hf-xet.dist
- python314Packages.huggingface-hub
- python314Packages.huggingface-hub.dist
- python314Packages.huggingface-hub_0
- python314Packages.huggingface-hub_0.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.kernels
- python314Packages.kernels.dist
- python314Packages.kserve-storage
- python314Packages.kserve-storage.dist
- python314Packages.lacuscore
- python314Packages.lacuscore.dist
- python314Packages.langchain-chroma
- python314Packages.langchain-chroma.dist
- python314Packages.langchain-mistralai
- python314Packages.langchain-mistralai.dist
- python314Packages.lida
- python314Packages.lida.dist
- python314Packages.litellm
- python314Packages.litellm.dist
- python314Packages.llama-cpp-python
- python314Packages.llama-cpp-python.dist
- python314Packages.llguidance
- python314Packages.llguidance.dist
- python314Packages.llm-command-r
- python314Packages.llm-command-r.dist
- python314Packages.llm-gguf
- python314Packages.llm-gguf.dist
- python314Packages.llmx
- python314Packages.llmx.dist
- python314Packages.manga-ocr
- python314Packages.manga-ocr.dist
- python314Packages.markitdown
- python314Packages.markitdown.dist
- python314Packages.mflux
- python314Packages.mflux.dist
- python314Packages.mistral-common
- python314Packages.mistral-common.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.optimum
- python314Packages.optimum-onnx
- python314Packages.optimum-onnx.dist
- python314Packages.optimum.dist
- python314Packages.outlines-core
- python314Packages.outlines-core.dist
- python314Packages.paddlex
- python314Packages.paddlex.dist
- python314Packages.pocket-tts
- python314Packages.pocket-tts.dist
- python314Packages.pypasser
- python314Packages.pypasser.dist
- python314Packages.pytorch-tokenizers
- python314Packages.pytorch-tokenizers.dist
- python314Packages.skorch
- python314Packages.skorch.dist
- python314Packages.speechrecognition
- python314Packages.speechrecognition.dist
- python314Packages.staticvectors
- python314Packages.staticvectors.dist
- python314Packages.tami4edgeapi
- python314Packages.tami4edgeapi.dist
- python314Packages.timm
- python314Packages.timm.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.tokenizers
- python314Packages.tokenizers.dist
- python314Packages.torchdata
- python314Packages.torchdata.dist
- python314Packages.torchinfo
- python314Packages.torchinfo.dist
- python314Packages.transformers
- python314Packages.transformers.dist
- python314Packages.xformers
- python314Packages.xformers.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- rclip
- rclip.dist
- rembg
- rembg.dist
- rlama
- seagoat
- seagoat.dist
- shell-gpt
- shell-gpt.dist
- tandoor-recipes
- tests.home-assistant-component-tests.tami4
- wyoming-faster-whisper
- wyoming-faster-whisper.dist

---

Error logs: `x86_64-linux`

python313Packages.accelerate
<pre>tests/test_state_checkpointing.py: 192 warnings
  /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=607) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/idq0dj2hshnas4dy2ivsridjcwwvd21k-python3.13-accelerate-1.12.0/lib/python3.13/site-packages/accelerate/utils/operations.py:127: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/nested/__init__.py:256: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /build/pytorch/aten/src/ATen/NestedTensorImpl.cpp:178.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_check_device_map_invalid_keys - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_buffer_check - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_buffer_check_and_multi_devices - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_fallback_allocation_and_buffers - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_utils.py::UtilsTester::test_pad_across_processes - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
= 5 failed, 235 passed, 242 skipped, 39 deselected, 223 warnings in 141.64s (0:02:21) =</pre>

python313Packages.cleanlab
<pre>    warnings.warn(

tests/test_multilabel_classification.py::TestMultiLabel::test_find_label_issues
  /build/source/cleanlab/filter.py:890: UserWarning: May not flag all label issues in class: 0, it has too few examples (see `min_examples_per_class` argument)
    warnings.warn(

tests/test_object_detection.py::test_visualize
  /build/source/cleanlab/object_detection/summary.py:418: RuntimeWarning: More than 20 figures have been opened. Figures created through the pyplot interface (`matplotlib.pyplot.figure`) are retained until explicitly closed and may consume too much memory. (To control this warning, see the rcParam `figure.max_open_warning`). Consider using `matplotlib.pyplot.close()`.
    fig, ax = plt.subplots(frameon=False, figsize=figsize)

tests/test_token_classification.py::test_find_label_issues[list labels]
tests/test_token_classification.py::test_find_label_issues[np.array labels]
  /build/source/cleanlab/token_classification/filter.py:83: UserWarning: `n_jobs` is not used when `low_memory=True`.
    warnings.warn(f&quot;`{arg_name}` is not used when `low_memory=True`.&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/datalab/datalab/test_datalab.py::test_near_duplicates_reuses_knn_graph - AssertionError: Run 2 should be slower because it does an extra check for outliers, which requires a KNN graph.
assert 6.450626267120242 &lt; 4.522831507027149
= 1 failed, 1031 passed, 21 deselected, 2 xfailed, 30227 warnings in 708.58s (0:11:48) =</pre>

python313Packages.mmengine
<pre>  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_analysis/test_jit_analysis.py::TestJitModelAnalysis::test_disable_warnings - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_hooks/test_early_stopping_hook.py::TestEarlyStoppingHook::test_after_val_epoch - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_lr_scheduler.py::TestLRScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_lr_scheduler.py::TestLRScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_momentum_scheduler.py::TestMomentumScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_momentum_scheduler.py::TestMomentumScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterSchedulerOptimWrapper::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterSchedulerOptimWrapper::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
= 10 failed, 777 passed, 124 skipped, 96 deselected, 446 warnings in 470.48s (0:07:50) =</pre>

python313Packages.torchao
<pre>  /nix/store/3bl9lpa8bsl4bfr6xp4i3z4al9s66qvs-python3.13-torchao-0.16.0/lib/python3.13/site-packages/torchao/quantization/pt2e/observer.py:263: UserWarning: Please use quant_min and quant_max to specify the range for observers.                     reduce_range will be deprecated in a future release of PyTorch.
    warnings.warn(

test/quantization/pt2e/test_x86inductor_fusion.py::TestDynamicPatternMatcher::test_q_attention_block
test/quantization/pt2e/test_x86inductor_fusion.py::TestDynamicPatternMatcher::test_q_attention_block
test/quantization/pt2e/test_x86inductor_fusion.py::TestDynamicPatternMatcher::test_qconv2d_maxpool2d_linear_dynamic_cpu
  /nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/_inductor/mkldnn_lowerings.py:764: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    torch.tensor(w_zp_tensor, dtype=torch.int32), name=w_zp.get_name()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/quantization/pt2e/test_x86inductor_quantizer.py::TestQuantizePT2EX86Inductor::test_set_module_name_with_mixed_configs - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED test/prototype/test_scheduler.py::TestScheduler::test_order_of_steps - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED test/test_low_bit_optim.py::TestQuantize::test_bf16_stochastic_round_dtensor_device_cpu_compile_False - torch.distributed.DistNetworkError: The server socket has failed to listen on any local network address. port: 29500, useIpv6: false, code: -98, name: EADDRINUSE, message: address already in use

To execute this test, run the following from the base repo dir:
    python test/test_low_bit_optim.py TestQuantize.test_bf16_stochastic_round_dtensor_device_cpu_compile_False

This message can be suppressed by setting PYTORCH_PRINT_REPRO_ON_FAILURE=0
=== 3 failed, 1216 passed, 7528 skipped, 1892 warnings in 596.54s (0:09:56) ====</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.accelerate
<pre>tests/test_scheduler.py: 20 warnings
  /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/multiprocessing/popen_fork.py:70: DeprecationWarning: This process (pid=607) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

tests/test_utils.py::UtilsTester::test_honor_type
  /nix/store/zxch3fpn7hbdp33bakhhxlqcp5ayzwmr-python3.14-accelerate-1.12.0/lib/python3.14/site-packages/accelerate/utils/operations.py:127: UserWarning: To copy construct from a tensor, it is recommended to use sourceTensor.detach().clone() or sourceTensor.detach().clone().requires_grad_(True), rather than torch.tensor(sourceTensor).
    return func(data, *args, **kwargs)

tests/test_utils.py::UtilsTester::test_pad_across_processes
  /nix/store/jnxvsp2x5zl4l6nabfc3scdg5ijpmfsx-python3.14-torch-2.11.0/lib/python3.14/site-packages/torch/nested/__init__.py:256: UserWarning: The PyTorch API of nested tensors is in prototype stage and will change in the near future. We recommend specifying layout=torch.jagged when constructing a nested tensor, as this layout receives active development, has better operator coverage, and works with torch.compile. (Triggered internally at /build/pytorch/aten/src/ATen/NestedTensorImpl.cpp:178.)
    return _nested.nested_tensor(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_check_device_map_invalid_keys - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_buffer_check - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_buffer_check_and_multi_devices - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_modeling_utils.py::ModelingUtilsTester::test_infer_auto_device_map_with_fallback_allocation_and_buffers - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_utils.py::UtilsTester::test_pad_across_processes - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
= 5 failed, 230 passed, 228 skipped, 58 deselected, 26 warnings in 200.54s (0:03:20) =</pre>

python314Packages.mmengine
<pre>  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_analysis/test_jit_analysis.py::TestJitModelAnalysis::test_disable_warnings - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_hooks/test_early_stopping_hook.py::TestEarlyStoppingHook::test_after_val_epoch - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_lr_scheduler.py::TestLRScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_lr_scheduler.py::TestLRScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_momentum_scheduler.py::TestMomentumScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_momentum_scheduler.py::TestMomentumScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterScheduler::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterScheduler::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterSchedulerOptimWrapper::test_overwrite_optimzer_step - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
FAILED tests/test_optim/test_scheduler/test_param_scheduler.py::TestParameterSchedulerOptimWrapper::test_scheduler_before_optim_warning - ModuleNotFoundError: No module named &#x27;torchvision&#x27;
= 10 failed, 777 passed, 124 skipped, 96 deselected, 515 warnings in 476.33s (0:07:56) =</pre>
