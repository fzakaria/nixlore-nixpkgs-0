From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: fix build, add torchvision to test dependencies
Date: Mon, 06 Apr 2026 09:16:03 +0000
Message-ID: <507217.c4191336887@nixpkgs.nixlore.dev>
In-Reply-To: <507217@nixpkgs.nixlore.dev>
References: <507217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507217#issuecomment-4191336887
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507217`
Commit: `39b4a2cfbf1aa3495f738d3dfde7bd909bd9cf93`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist

  :white_check_mark: 96 packages built:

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
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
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
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.accelerate
- python314Packages.accelerate.dist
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

---

Error logs: `x86_64-linux`

python313Packages.docling-ibm-models
<pre>collecting ...
collecting 0 items / 1 error
collecting 6 items / 1 error
collected 8 items / 1 error / 4 deselected / 4 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/fj1fxjqz57n4694mm60664ysmfzybgq8-python3.13-transformers-5.5.0/lib/python3.13/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 deselected, 1 error in 4.90s ========================</pre>

python313Packages.unsloth-zoo
<pre>  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/r9bqcjkqgxdy4qgmi4wvjc70bkkl5jns-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 284, in &lt;module&gt;
    from .temporary_patches import (
        encode_conversations_with_harmony,
    )
  File &quot;/nix/store/r9bqcjkqgxdy4qgmi4wvjc70bkkl5jns-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/__init__.py&quot;, line 22, in &lt;module&gt;
    from .gpt_oss import *
  File &quot;/nix/store/r9bqcjkqgxdy4qgmi4wvjc70bkkl5jns-python3.13-unsloth-zoo-2026.3.4/lib/python3.13/site-packages/unsloth_zoo/temporary_patches/gpt_oss.py&quot;, line 1125, in &lt;module&gt;
    device_memory = torch.cuda.memory.mem_get_info(0)[-1]
                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/memory.py&quot;, line 842, in mem_get_info
    return torch.cuda.cudart().cudaMemGetInfo(device)
           ~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 555, in cudart
    _lazy_init()
    ~~~~~~~~~~^^
  File &quot;/nix/store/abhws7jn1517m2541nsj6hs22jsb7x3d-python3.13-torch-2.11.0/lib/python3.13/site-packages/torch/cuda/__init__.py&quot;, line 471, in _lazy_init
    raise AssertionError(&quot;Torch not compiled with CUDA enabled&quot;)
AssertionError: Torch not compiled with CUDA enabled</pre>

python314Packages.docling-ibm-models
<pre>collecting ...
collecting 0 items / 1 error
collecting 6 items / 1 error
collected 8 items / 1 error / 4 deselected / 4 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/wcdssw7y8z4zylyikqf2bkiw7gc0jrb4-python3.14-transformers-5.5.0/lib/python3.14/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 deselected, 1 error in 3.94s ========================</pre>
