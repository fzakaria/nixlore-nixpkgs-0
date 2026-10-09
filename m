From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.610.43 -> 13.615.71
Date: Fri, 09 Oct 2026 15:29:17 +0000
Message-ID: <571951.c6083988748@nixpkgs.nixlore.dev>
In-Reply-To: <571951@nixpkgs.nixlore.dev>
References: <571951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571951#issuecomment-6083988748
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571951 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `f9e9489b9f2f2d3b2a46a7d635f05feec458c0e2`

---
### `x86_64-linux`

  ⏩ 6 packages marked as broken and skipped:

- python313Packages.vllm
- python313Packages.kserve
- python314Packages.vllm
- vllm
- python314Packages.kserve
- python313Packages.torchrl

  ❌ 3 packages failed to build:

- xpraWithNvenc
- python313Packages.mmcv
- python314Packages.mmcv

  ✅ 46 packages built:

- python313Packages.nvidia-ml-py
- python313Packages.pynvml
- nvitop
- gwe
- python313Packages.gpustat
- python313Packages.scalene
- python313Packages.dvclive
- python314Packages.dvclive
- python313Packages.flashinfer-python
- python314Packages.gpustat
- python313Packages.torch-memory-saver
- python314Packages.flashinfer-python
- python313Packages.onnxscript
- python314Packages.deepspeed
- python314Packages.nvidia-ml-py
- python313Packages.rsl-rl-lib
- python313Packages.onnx-asr
- python314Packages.pynvml
- python314Packages.onnxscript
- python313Packages.amd-quark
- python314Packages.scalene
- python314Packages.onnx-asr
- python314Packages.rsl-rl-lib
- python314Packages.transformer-engine-pytorch
- python313Packages.transformer-engine-pytorch
- python313Packages.torchlensmaker
- scalene
- whichllm
- python314Packages.torchlensmaker
- python314Packages.torch-memory-saver
- python313Packages.xformers
- python313Packages.mistral-inference
- python313Packages.mmengine
- python313Packages.deepspeed
- python314Packages.mmengine
- python313Packages.transformer-engine
- python314Packages.amd-quark
- python314Packages.xformers
- mistral-inference
- python313Packages.codecarbon
- python314Packages.codecarbon
- python314Packages.unsloth
- python314Packages.mistral-inference
- python313Packages.pytorch-bench
- python313Packages.unsloth
- python314Packages.pytorch-bench

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 658 of /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 732 of /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 681 of /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 760 of /nix/store/m38wglsqnh1mrmj2cmqa3pjb6w4yjxdi-glibc-2.44-25-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

python313Packages.mmcv
<pre>  File &quot;/nix/store/xj957c9h11824lg9j79f7wrh29vvx3xa-python3.13-setuptools-80.10.2/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/xj957c9h11824lg9j79f7wrh29vvx3xa-python3.13-setuptools-80.10.2/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/xj957c9h11824lg9j79f7wrh29vvx3xa-python3.13-setuptools-80.10.2/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/81f361r8dxydx8xx5j2n1vc4ndxwh73b-python3.13-torch-2.13.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 817, in build_extensions
    _check_cuda_version(compiler_name, compiler_version)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/81f361r8dxydx8xx5j2n1vc4ndxwh73b-python3.13-torch-2.13.0/lib/python3.13/site-packages/torch/utils/cpp_extension.py&quot;, line 675, in _check_cuda_version
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: The current installed version of g++ (16.2.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (&gt;=6.0.0, &lt;15.0).

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.mmcv
<pre>  File &quot;/nix/store/wb4bnzd4knc9mjgaihh5h52fh0h3izl9-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;/nix/store/wb4bnzd4knc9mjgaihh5h52fh0h3izl9-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/wb4bnzd4knc9mjgaihh5h52fh0h3izl9-python3.14-setuptools-80.10.2/lib/python3.14/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/kngahx2xms7h6xbv25wkvsffjs4gl39x-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 817, in build_extensions
    _check_cuda_version(compiler_name, compiler_version)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kngahx2xms7h6xbv25wkvsffjs4gl39x-python3.14-torch-2.13.0/lib/python3.14/site-packages/torch/utils/cpp_extension.py&quot;, line 675, in _check_cuda_version
    raise RuntimeError(
    ...&lt;3 lines&gt;...
    )
RuntimeError: The current installed version of g++ (16.2.0) is greater than the maximum required version by CUDA 12.9. Please make sure to use an adequate version of g++ (&gt;=6.0.0, &lt;15.0).

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
