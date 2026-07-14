From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.26.0 -> 1.27.1
Date: Tue, 14 Jul 2026 22:28:46 +0000
Message-ID: <541892.c4974588746@nixpkgs.nixlore.dev>
In-Reply-To: <541892@nixpkgs.nixlore.dev>
References: <541892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541892#issuecomment-4974588746
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541892`
Commit: `513cb1ebd7b746ccf06ca98ae8db433eaf24192a`

---
### `aarch64-darwin`

  :x: 17 packages failed to build:

- colmap
- exo
- maa-assistant-arknights
- maa-cli
- python313Packages.mmcv
- python313Packages.tinygrad
- python314Packages.chromadb
- python314Packages.langchain-chroma
- python314Packages.llama-index-vector-stores-chroma
- python314Packages.mmcv
- python314Packages.tinygrad
- whisperx (python314Packages.whisperx)
- rapidraw
- rclip
- seagoat
- vtk_9_6
- whisper-ctranslate2

  :white_check_mark: 72 packages built:

- credsweeper (python314Packages.credsweeper)
- deface
- handy
- hns
- lacus
- libretranslate (python314Packages.libretranslate)
- magika (python314Packages.magika)
- markitdown-mcp
- murmure
- onnxruntime
- openseeface
- opentrack
- piper-phonemize
- python313Packages.amd-quark
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.chromadb
- python313Packages.credsweeper
- python313Packages.fastembed
- python313Packages.faster-whisper
- python313Packages.gliner
- python313Packages.lacuscore
- python313Packages.langchain-chroma
- python313Packages.libretranslate
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.magika
- python313Packages.markitdown
- python313Packages.minisbd
- python313Packages.onnx-asr
- python313Packages.onnx-ir
- python313Packages.onnxruntime
- python313Packages.onnxscript
- python313Packages.piper-phonemize
- python313Packages.pypasser
- python313Packages.rapidocr
- python313Packages.rapidocr-onnxruntime
- python313Packages.rembg
- python313Packages.sherpa-onnx
- python313Packages.speechrecognition
- python313Packages.tami4edgeapi
- python313Packages.translatehtml
- python313Packages.ultralytics
- python313Packages.unstructured-inference
- python313Packages.whisperx
- python314Packages.amd-quark
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.fastembed
- python314Packages.faster-whisper
- python314Packages.gliner
- python314Packages.lacuscore
- python314Packages.markitdown
- python314Packages.minisbd
- python314Packages.onnx-asr
- python314Packages.onnx-ir
- python314Packages.onnxruntime
- python314Packages.onnxscript
- python314Packages.piper-phonemize
- python314Packages.pypasser
- python314Packages.rapidocr
- python314Packages.rapidocr-onnxruntime
- python314Packages.rembg
- python314Packages.sherpa-onnx
- python314Packages.speechrecognition
- python314Packages.tami4edgeapi
- python314Packages.translatehtml
- ultralytics (python314Packages.ultralytics)
- python314Packages.unstructured-inference
- rabbit-ng
- rembg
- sherpa-onnx
- unstructured-api

---

Error logs: `aarch64-darwin`

colmap
<pre>[----------] Global test environment set-up.
[----------] 4 tests from CalibrateViewGraph
[ RUN      ] CalibrateViewGraph.Nominal
[       OK ] CalibrateViewGraph.Nominal (227 ms)
[ RUN      ] CalibrateViewGraph.PriorFocalLength
[       OK ] CalibrateViewGraph.PriorFocalLength (7 ms)
[ RUN      ] CalibrateViewGraph.ConfigTagging
[       OK ] CalibrateViewGraph.ConfigTagging (12 ms)
[ RUN      ] CalibrateViewGraph.RelativePoseReestimation

99% tests passed, 2 tests failed out of 146

Total Test time (real) = 1510.29 sec

The following tests FAILED:
	  9 - controllers/global_pipeline_test (Timeout)
	 25 - estimators/view_graph_calibration_test (Timeout)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

python313Packages.tinygrad
<pre>  /nix/var/nix/builds/nix-19662-2301193939/source/tinygrad/uop/ops.py:941: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if self.op is Ops.XOR and s1_vmin == s1_vmax == -1 and isinstance(s0_vmin, int) and isinstance(s0_vmax, int): return ~s0_vmax, ~s0_vmin

test/null/test_device.py::TestDevice::test_env_online
  /nix/store/w6p8h3s59lyby07cki20na2qaz240w14-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored in: &lt;function LLVMCompiler.__del__ at 0x10c0d2d40&gt;

  Traceback (most recent call last):
    File &quot;/nix/var/nix/builds/nix-19662-2301193939/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 23.861627833044622 not less than 9.0 : should exit immediately on emulator exception, took 23.9s
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 36 warnings in 3378.62s (0:56:18) =</pre>

python314Packages.tinygrad
<pre>  /nix/store/z3qxbhvmy6vw4mprdwcj3ykb30c3ggsq-python3.14-pytest-9.0.3/lib/python3.14/site-packages/_pytest/unraisableexception.py:67: PytestUnraisableExceptionWarning: Exception ignored while calling deallocator &lt;function LLVMCompiler.__del__ at 0x10a95a090&gt;: None

  Traceback (most recent call last):
    File &quot;/nix/var/nix/builds/nix-19662-2301193959/source/tinygrad/runtime/support/compiler_cpu.py&quot;, line 72, in __del__
      llvm.LLVMDisposePassBuilderOptions(self.pbo)
                                         ^^^^^^^^
  AttributeError: &#x27;CPULLVMCompiler&#x27; object has no attribute &#x27;pbo&#x27;

    warnings.warn(pytest.PytestUnraisableExceptionWarning(msg))

test/backend/test_ops.py::TestOps::test_minimum
test/backend/test_ops.py::TestOps::test_minimum
  /nix/var/nix/builds/nix-19662-2301193959/source/tinygrad/uop/ops.py:941: DeprecationWarning: Bitwise inversion &#x27;~&#x27; on bool is deprecated and will be removed in Python 3.16. This returns the bitwise inversion of the underlying int object and is usually not what you expect from negating a bool. Use the &#x27;not&#x27; operator for boolean negation or ~int(x) if you really want the bitwise inversion of the underlying int.
    if self.op is Ops.XOR and s1_vmin == s1_vmax == -1 and isinstance(s0_vmin, int) and isinstance(s0_vmax, int): return ~s0_vmax, ~s0_vmin

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/amd/test_mockgpu_invalid.py::TestMockGPUInvalidInstruction::test_unsupported_instruction_raises - AssertionError: 37.57677537499694 not less than 9.0 : should exit immediately on emulator exception, took 37.6s
= 1 failed, 4288 passed, 710 skipped, 36 xfailed, 36 warnings in 2352.81s (0:39:12) =</pre>

rclip
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rclip-3.2.3-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-19662-2301193976/source/dist /nix/var/nix/builds/nix-19662-2301193976/source
Unpacking to: unpacked/rclip-3.2.3...OK
Repacking wheel as ./rclip-3.2.3-py3-none-any.whl...OK
/nix/var/nix/builds/nix-19662-2301193976/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rclip-3.2.3-py3-none-any.whl
  - coremltools not installed</pre>
