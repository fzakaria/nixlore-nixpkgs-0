From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: 1.12.0 -> 1.13.0
Date: Wed, 08 Apr 2026 18:26:07 +0000
Message-ID: <507788.c4208541770@nixpkgs.nixlore.dev>
In-Reply-To: <507788@nixpkgs.nixlore.dev>
References: <507788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507788#issuecomment-4208541770
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507788`
Commit: [`c4fcf9c763e96cea51d7b6e5917f84c0838b10be`](https://github.com/NixOS/nixpkgs/commit/c4fcf9c763e96cea51d7b6e5917f84c0838b10be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4fcf9c763e96cea51d7b6e5917f84c0838b10be..pull/507788/head))
Merge: [`c8c55db444a55d040bb9f3701ccfd27487ebee73`](https://github.com/NixOS/nixpkgs/commit/c8c55db444a55d040bb9f3701ccfd27487ebee73)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/24150504286

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist

  :white_check_mark: 100 packages built:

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
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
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
<pre>collecting 0 items / 1 error
collecting 6 items / 1 error
collecting 8 items / 1 error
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
======================= 4 deselected, 1 error in 12.56s ========================</pre>

python314Packages.docling-ibm-models
<pre>collecting 0 items / 1 error
collecting 6 items / 1 error
collecting 8 items / 1 error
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
======================= 4 deselected, 1 error in 11.46s ========================</pre>

---
### `aarch64-linux`

  :x: 38 packages failed to build:

- exo
- exo.dist
- heretic (python313Packages.heretic-llm)
- heretic.dist (python313Packages.heretic-llm.dist)
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.heretic-llm
- python314Packages.heretic-llm.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.peft
- python314Packages.peft.dist
- python314Packages.stanza
- python314Packages.stanza.dist
- ramalama
- ramalama.dist

  :white_check_mark: 48 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- open-webui
- open-webui.dist
- openllm
- openllm.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.accelerate
- python314Packages.accelerate.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.peacasso
- python314Packages.peacasso.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.trl
- python314Packages.trl.dist
- python314Packages.txtai
- python314Packages.txtai.dist

---

Error logs: `aarch64-linux`

python313Packages.docling-ibm-models
<pre>
==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/i0ddlxdbb5v8p03pf3iz90zr9mf387j8-python3.13-transformers-5.5.0/lib/python3.13/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
------------------------------- Captured stderr --------------------------------
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 4 deselected, 1 error in 13.69s ========================</pre>

python313Packages.peft
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
0.06s call     tests/test_lorafa.py::test_LoraFAOptimizer_step
0.06s call     tests/test_shira.py::TestShira::test_multiple_adapters_save_load
0.06s call     tests/test_vblora.py::TestVBLoRA::test_save_load[False]
0.06s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_false
0.06s call     tests/test_vblora.py::TestVBLoRA::test_resume_training_model_with_topk_weights
0.05s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_false
0.05s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_true
0.05s call     tests/test_vblora.py::TestVBLoRA::test_save_load[True]
0.05s call     tests/test_shira.py::TestShira::test_save_load_custom_mask_function
0.04s call     tests/test_shira.py::TestShira::test_save_load_default_random_mask_with_seed_function
=========================== short test summary info ============================
FAILED tests/test_randlora.py::TestRandLora::test_randlora_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/test_shira.py::TestShira::test_shira_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/test_vblora.py::TestVBLoRA::test_vblora_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/test_vera.py::TestVera::test_vera_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
=========== 4 failed, 55 passed, 108 skipped, 15 warnings in 15.96s ============</pre>

python314Packages.docling-ibm-models
<pre>
==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/ckmrsfg4lh71rbswvh5930i1yvxg2l7q-python3.14-transformers-5.5.0/lib/python3.14/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
------------------------------- Captured stderr --------------------------------
Error in cpuinfo: failed to parse the list of possible processors in /sys/devices/system/cpu/possible
Error in cpuinfo: failed to parse the list of present processors in /sys/devices/system/cpu/present
Error in cpuinfo: failed to parse both lists of possible and present processors
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 deselected, 1 error in 9.84s ========================</pre>

python314Packages.peft
<pre>    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
0.12s call     tests/test_shira.py::TestShira::test_multiple_adapters_save_load
0.10s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_true
0.09s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_false
0.09s call     tests/test_vblora.py::TestVBLoRA::test_save_load[False]
0.08s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_true
0.08s call     tests/test_vblora.py::TestVBLoRA::test_resume_training_model_with_topk_weights
0.08s call     tests/test_lorafa.py::test_LoraFAOptimizer_step
0.07s call     tests/test_vblora.py::TestVBLoRA::test_save_load[True]
0.07s call     tests/test_shira.py::TestShira::test_save_load_default_random_mask_with_seed_function
0.06s call     tests/test_shira.py::TestShira::test_save_load_custom_mask_function
=========================== short test summary info ============================
FAILED tests/test_randlora.py::TestRandLora::test_randlora_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/test_shira.py::TestShira::test_shira_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/test_vblora.py::TestVBLoRA::test_vblora_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
FAILED tests/test_vera.py::TestVera::test_vera_dtypes[dtype1] - RuntimeError: Failed to initialize cpuinfo!
=========== 4 failed, 55 passed, 108 skipped, 15 warnings in 25.58s ============</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.mlx-vlm
- python314Packages.mlx-vlm.dist

  :white_check_mark: 92 packages built:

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
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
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
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- ramalama
- ramalama.dist
- tts
- tts.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python313Packages.docling-ibm-models
<pre>collecting 0 items / 1 error
collecting 6 items / 1 error
collecting 8 items / 1 error
collected 8 items / 1 error / 4 deselected / 4 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/hdkjc5k2ckyvmvl14wj613miizrxr372-python3.13-transformers-5.5.0/lib/python3.13/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 4 deselected, 1 error in 9.64s ========================</pre>

python313Packages.mlx-vlm
<pre>    import os
    from shutil import copyfile
    from typing import Dict, List, Optional, Tuple, Union

    import mlx.core as mx
    import numpy as np
&gt;   import sentencepiece as spm
E   ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;

mlx_vlm/models/ernie4_5_moe_vl/processing_ernie4_5_moe_vl.py:10: ModuleNotFoundError
=========================== short test summary info ============================
FAILED mlx_vlm/tests/test_models.py::TestModels::test_ernie4_5_moe_vl - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_models.py::TestChunkedPrefillRoPE::test_ernie_chunked_prefill_rope - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_helper_functions - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_image_processor - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_processor_class_attributes - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_text_only - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_with_image - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLPatch::test_patch_intercepts - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
=========== 8 failed, 289 passed, 1 skipped, 9 deselected in 18.66s ============</pre>

python314Packages.docling-ibm-models
<pre>collecting 0 items / 1 error
collecting 6 items / 1 error
collecting 8 items / 1 error
collected 8 items / 1 error / 4 deselected / 4 selected

==================================== ERRORS ====================================
____________ ERROR collecting tests/test_code_formula_predictor.py _____________
tests/test_code_formula_predictor.py:10: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.code_formula_predictor import CodeFormulaPredictor
docling_ibm_models/code_formula_model/code_formula_predictor.py:15: in &lt;module&gt;
    from docling_ibm_models.code_formula_model.models.sam_opt_image_processor import (
docling_ibm_models/code_formula_model/models/sam_opt_image_processor.py:31: in &lt;module&gt;
    AutoImageProcessor.register(
/nix/store/8v7mwjmya9654ps3j494sbwz75qxh4lq-python3.14-transformers-5.5.0/lib/python3.14/site-packages/transformers/models/auto/image_processing_auto.py:811: in register
    raise ValueError(
E   ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
=========================== short test summary info ============================
ERROR tests/test_code_formula_predictor.py - ValueError: Image processor class for backend &#x27;pil&#x27; must inherit from `BaseImageProcessor`. Got: &lt;class &#x27;docling_ibm_models.code_formula_model.models.sam_opt_image_processor.SamOptImageProcessor&#x27;&gt;
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================= 4 deselected, 1 error in 17.19s ========================</pre>

python314Packages.mlx-vlm
<pre>    import os
    from shutil import copyfile
    from typing import Dict, List, Optional, Tuple, Union

    import mlx.core as mx
    import numpy as np
&gt;   import sentencepiece as spm
E   ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;

mlx_vlm/models/ernie4_5_moe_vl/processing_ernie4_5_moe_vl.py:10: ModuleNotFoundError
=========================== short test summary info ============================
FAILED mlx_vlm/tests/test_models.py::TestModels::test_ernie4_5_moe_vl - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_models.py::TestChunkedPrefillRoPE::test_ernie_chunked_prefill_rope - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_helper_functions - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_image_processor - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_processor_class_attributes - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_text_only - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLProcessor::test_with_image - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
FAILED mlx_vlm/tests/test_processors.py::TestErnie4_5VLPatch::test_patch_intercepts - ModuleNotFoundError: No module named &#x27;sentencepiece&#x27;
=========== 8 failed, 289 passed, 1 skipped, 9 deselected in 13.62s ============</pre>
