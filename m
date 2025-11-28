From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: 1.11.0 -> 1.12.0
Date: Fri, 28 Nov 2025 20:56:52 +0000
Message-ID: <466028.c3590434428@nixpkgs.nixlore.dev>
In-Reply-To: <466028@nixpkgs.nixlore.dev>
References: <466028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466028#issuecomment-3590434428
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466028`
Commit: `3f7c9896de777571d9ab41c05d148c0b167203b3`

---
### `aarch64-darwin`

  :x: 46 packages failed to build:

- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.mlx-lm
- python312Packages.mlx-lm.dist
- python312Packages.mlx-vlm
- python312Packages.mlx-vlm.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- ramalama
- ramalama.dist

  :white_check_mark: 54 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.peacasso
- python312Packages.peacasso.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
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
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tts
- tts.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python312Packages.docling-ibm-models
<pre>adding &#x27;docling_ibm_models/tableformer/utils/mem_monitor.py&#x27;
adding &#x27;docling_ibm_models/tableformer/utils/utils.py&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/METADATA&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/WHEEL&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/top_level.txt&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built docling_ibm_models-3.9.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-docling-ibm-models-3.9.1.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.12-docling-ibm-models-3.9.1.drv-0/b/source
Unpacking to: unpacked/docling_ibm_models-3.9.1...OK
Repacking wheel as ./docling_ibm_models-3.9.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-docling-ibm-models-3.9.1.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_ibm_models-3.9.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=10.0.0 not satisfied by version 12.0.0</pre>

python312Packages.peft
<pre>tests/test_lorafa.py::test_LoraFAOptimizer_step
  /nix/store/0irxi4a7cf38c59ip1lj6r1ap12955hg-python3.12-peft-0.17.1/lib/python3.12/site-packages/peft/optimizers/lorafa.py:149: UserWarning: The operator &#x27;aten::linalg_svd&#x27; is not currently supported on the MPS backend and will fall back to run on the CPU. This may have performance implications. (Triggered internally at /private/tmp/nix-build-python3.12-torch-2.9.1.drv-2/pytorch/aten/src/ATen/mps/MPSFallback.mm:15.)
    AA_T_inv = torch.linalg.pinv(AA_T + delta * torch.eye(A.shape[0]).to(A.device))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
0.61s call     tests/test_lorafa.py::test_LoraFAOptimizer_step
0.13s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_true
0.10s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_projection_false_contains_no_randlora_A_randlora_B
0.10s call     tests/test_shira.py::TestShira::test_multiple_adapters_save_load
0.07s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_true
0.06s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_false
0.06s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_false
0.05s call     tests/test_vblora.py::TestVBLoRA::test_save_load[False]
0.04s call     tests/test_lora_variants.py::TestLoraVariants::test_dora_params_have_gradients
0.04s call     tests/test_shira.py::TestShira::test_save_load_custom_mask_function
=========================== short test summary info ============================
FAILED tests/test_vblora.py::TestVBLoRA::test_resume_training_model_with_topk_weights
FAILED tests/test_vblora.py::TestVBLoRA::test_save_load[True]
============ 2 failed, 56 passed, 36 skipped, 13 warnings in 16.43s ============</pre>

python313Packages.docling-ibm-models
<pre>adding &#x27;docling_ibm_models/tableformer/utils/mem_monitor.py&#x27;
adding &#x27;docling_ibm_models/tableformer/utils/utils.py&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/METADATA&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/WHEEL&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/top_level.txt&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built docling_ibm_models-3.9.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-docling-ibm-models-3.9.1.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-docling-ibm-models-3.9.1.drv-0/b/source
Unpacking to: unpacked/docling_ibm_models-3.9.1...OK
Repacking wheel as ./docling_ibm_models-3.9.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-docling-ibm-models-3.9.1.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_ibm_models-3.9.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=10.0.0 not satisfied by version 12.0.0</pre>

python313Packages.peft
<pre>tests/test_lorafa.py::test_LoraFAOptimizer_step
  /nix/store/zx4d4ymycpaj50r814san22mc26nz4if-python3.13-peft-0.17.1/lib/python3.13/site-packages/peft/optimizers/lorafa.py:149: UserWarning: The operator &#x27;aten::linalg_svd&#x27; is not currently supported on the MPS backend and will fall back to run on the CPU. This may have performance implications. (Triggered internally at /private/tmp/nix-build-python3.13-torch-2.9.1.drv-1/pytorch/aten/src/ATen/mps/MPSFallback.mm:15.)
    AA_T_inv = torch.linalg.pinv(AA_T + delta * torch.eye(A.shape[0]).to(A.device))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
============================= slowest 10 durations =============================
0.59s call     tests/test_lorafa.py::test_LoraFAOptimizer_step
0.15s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_false
0.12s call     tests/test_shira.py::TestShira::test_multiple_adapters_save_load
0.10s call     tests/test_vblora.py::TestVBLoRA::test_save_load[False]
0.10s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_true
0.07s call     tests/test_vera.py::TestVera::test_multiple_adapters_save_load_save_projection_false
0.06s setup    tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_projection_true_contains_randlora_A_randlora_B
0.06s call     tests/test_lora_variants.py::TestLoraVariants::test_dora_params_have_gradients
0.06s call     tests/test_randlora.py::TestRandLora::test_multiple_adapters_save_load_save_projection_true
0.05s call     tests/test_shira.py::TestShira::test_save_load_custom_mask_function
=========================== short test summary info ============================
FAILED tests/test_vblora.py::TestVBLoRA::test_save_load[True]
FAILED tests/test_vblora.py::TestVBLoRA::test_resume_training_model_with_topk_weights
============ 2 failed, 56 passed, 36 skipped, 13 warnings in 15.69s ============</pre>
