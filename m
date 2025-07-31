From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-jobkit: 1.1.1 -> 1.2.0
Date: Thu, 31 Jul 2025 18:15:53 +0000
Message-ID: <429124.c3140918638@nixpkgs.nixlore.dev>
In-Reply-To: <429124@nixpkgs.nixlore.dev>
References: <429124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429124#issuecomment-3140918638
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429124`
Commit: `ef00b6e47a500ac29dccde9eba4e53a3805392c9`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- python312Packages.docling-jobkit
- python312Packages.docling-jobkit.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-jobkit
- python313Packages.docling-jobkit.dist

---

Error logs: `aarch64-darwin`

python312Packages.docling-jobkit
<pre>E     - InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview-mlx-bf16', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.MLX: 'mlx'>, transformers_model_type=<TransformersModelType.AUTOMODEL: 'automodel'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
E     ?                                                                                                                                                        ^^^^^^^^^^^                                                                                                                               ^^   ^^^
E     + InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.TRANSFORMERS: 'transformers'>, transformers_model_type=<TransformersModelType.AUTOMODEL_VISION2SEQ: 'automodel-vision2seq'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.CPU: 'cpu'>, <AcceleratorDevice.CUDA: 'cuda'>, <AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
E     ?                                                                                                                                                        ^^                                                                                                                              ++++++++ ^^^   ^^^^^^^^^^^^                                                            +++++++++++            +++++++++++                                                                                              ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
------------------------------ Captured log call -------------------------------
WARNING  docling_jobkit.convert.manager:manager.py:232 To run SmolDocling faster, please install mlx-vlm:
pip install mlx-vlm
==================================== PASSES ====================================
=========================== short test summary info ============================
PASSED tests/test_options.py::test_to_list_of_strings
PASSED tests/test_options.py::test_options_cache_key
PASSED tests/test_s3_helper.py::test_strip_prefix_postfix
FAILED tests/test_options.py::test_options_validator - AssertionError: assert InlineVlmOpti...w_tokens=4096) == InlineVlmOpti...w_tokens=4096)

  Full diff:
  - InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview-mlx-bf16', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.MLX: 'mlx'>, transformers_model_type=<TransformersModelType.AUTOMODEL: 'automodel'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
  ?                                                                                                                                                        ^^^^^^^^^^^                                                                                                                               ^^   ^^^
  + InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.TRANSFORMERS: 'transformers'>, transformers_model_type=<TransformersModelType.AUTOMODEL_VISION2SEQ: 'automodel-vision2seq'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.CPU: 'cpu'>, <AcceleratorDevice.CUDA: 'cuda'>, <AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
  ?                                                                                                                                                        ^^                                                                                                                              ++++++++ ^^^   ^^^^^^^^^^^^                                                            +++++++++++            +++++++++++                                                                                              ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
================== 1 failed, 3 passed, 3 deselected in 7.42s ===================</pre>

python313Packages.docling-jobkit
<pre>E     - InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview-mlx-bf16', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.MLX: 'mlx'>, transformers_model_type=<TransformersModelType.AUTOMODEL: 'automodel'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
E     ?                                                                                                                                                        ^^^^^^^^^^^                                                                                                                               ^^   ^^^
E     + InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.TRANSFORMERS: 'transformers'>, transformers_model_type=<TransformersModelType.AUTOMODEL_VISION2SEQ: 'automodel-vision2seq'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.CPU: 'cpu'>, <AcceleratorDevice.CUDA: 'cuda'>, <AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
E     ?                                                                                                                                                        ^^                                                                                                                              ++++++++ ^^^   ^^^^^^^^^^^^                                                            +++++++++++            +++++++++++                                                                                              ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
------------------------------ Captured log call -------------------------------
WARNING  docling_jobkit.convert.manager:manager.py:232 To run SmolDocling faster, please install mlx-vlm:
pip install mlx-vlm
==================================== PASSES ====================================
=========================== short test summary info ============================
PASSED tests/test_options.py::test_to_list_of_strings
PASSED tests/test_options.py::test_options_cache_key
PASSED tests/test_s3_helper.py::test_strip_prefix_postfix
FAILED tests/test_options.py::test_options_validator - AssertionError: assert InlineVlmOpti...w_tokens=4096) == InlineVlmOpti...w_tokens=4096)

  Full diff:
  - InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview-mlx-bf16', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.MLX: 'mlx'>, transformers_model_type=<TransformersModelType.AUTOMODEL: 'automodel'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
  ?                                                                                                                                                        ^^^^^^^^^^^                                                                                                                               ^^   ^^^
  + InlineVlmOptions(kind='inline_model_options', prompt='Convert this page to docling.', scale=2.0, max_size=None, repo_id='ds4sd/SmolDocling-256M-preview', trust_remote_code=False, load_in_8bit=True, llm_int8_threshold=6.0, quantized=False, inference_framework=<InferenceFramework.TRANSFORMERS: 'transformers'>, transformers_model_type=<TransformersModelType.AUTOMODEL_VISION2SEQ: 'automodel-vision2seq'>, response_format=<ResponseFormat.DOCTAGS: 'doctags'>, torch_dtype=None, supported_devices=[<AcceleratorDevice.CPU: 'cpu'>, <AcceleratorDevice.CUDA: 'cuda'>, <AcceleratorDevice.MPS: 'mps'>], temperature=0.0, stop_strings=[], extra_generation_config={}, use_kv_cache=True, max_new_tokens=4096)
  ?                                                                                                                                                        ^^                                                                                                                              ++++++++ ^^^   ^^^^^^^^^^^^                                                            +++++++++++            +++++++++++                                                                                              ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
================== 1 failed, 3 passed, 3 deselected in 6.67s ===================</pre>
