From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ggml: 0.9.7 -> 0.9.8
Date: Mon, 16 Mar 2026 23:28:54 +0000
Message-ID: <500512.c4071295367@nixpkgs.nixlore.dev>
In-Reply-To: <500512@nixpkgs.nixlore.dev>
References: <500512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500512#issuecomment-4071295367
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500512`
Commit: `e6de8435c7bc5a08e4147c7561fc8e5369ad3a92`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- exo
- exo.dist
- ggml
- python313Packages.ggml-python
- python313Packages.ggml-python.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.ggml-python
- python314Packages.ggml-python.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- exo
- exo.dist
- ggml
- python313Packages.ggml-python
- python313Packages.ggml-python.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.ggml-python
- python314Packages.ggml-python.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.tinygrad
- python313Packages.tinygrad.dist

  :white_check_mark: 7 packages built:

- ggml
- python313Packages.ggml-python
- python313Packages.ggml-python.dist
- python314Packages.ggml-python
- python314Packages.ggml-python.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist

---
### `aarch64-darwin`

  :white_check_mark: 11 packages built:

- exo
- exo.dist
- ggml
- python313Packages.ggml-python
- python313Packages.ggml-python.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python314Packages.ggml-python
- python314Packages.ggml-python.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist

---

Error logs: `x86_64-darwin`

python313Packages.tinygrad
<pre>FAILED test/test_method_cache.py::TestMethodCache::test_nested_methodcache_swap - tinygrad.device.CompileError: OpenCL Compile Error
FAILED test/test_method_cache.py::TestMethodCache::test_simple_methodcache - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_opt_gemm.py::TestOptGemm::test_gemm_unrolled_permute_l_22 - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_opt_gemm.py::TestOptGemm::test_gemm_unrolled_permute_l_42 - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_opt_gemm.py::TestOptGemm::test_gemm_unrolled_permute_l_424 - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_opt_gemm.py::TestOptGemm::test_gemm_unrolled_permute_l_44 - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_bound_range - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_grad_acc - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_scheduled - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_scheduled_setitem - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_scheduled_variable - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_scheduled_variable_setitem - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_outerworld_range.py::TestOuterworldRange::test_model_variable - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_pickle.py::TestPickleJIT::test_inspect - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_pickle.py::TestPickleJIT::test_size - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_softmax_fusion.py::TestSoftmaxFusion::test_auto_softmax - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_softmax_fusion.py::TestSoftmaxFusion::test_norm - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_softmax_fusion.py::TestSoftmaxFusion::test_softmax - tinygrad.device.CompileError: OpenCL Compile Error
ERROR test/test_softmax_fusion.py::TestSoftmaxFusion::test_softmax_bw - tinygrad.device.CompileError: OpenCL Compile Error
= 1522 failed, 1017 passed, 644 skipped, 38 xfailed, 9 warnings, 17 errors in 1955.31s (0:32:35) =</pre>
