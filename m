From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.610.43 -> 13.615.71
Date: Fri, 09 Oct 2026 12:39:15 +0000
Message-ID: <571951.c6081060779@nixpkgs.nixlore.dev>
In-Reply-To: <571951@nixpkgs.nixlore.dev>
References: <571951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571951#issuecomment-6081060779
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571951`
Commit: `f9e9489b9f2f2d3b2a46a7d635f05feec458c0e2`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- openllm
- python313Packages.bentoml
- python314Packages.bentoml

  ❌ 3 packages failed to build:

- xpraWithNvenc
- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 20 packages built:

- python313Packages.nvidia-ml-py
- python313Packages.pynvml
- python313Packages.gpustat
- python314Packages.nvidia-ml-py
- python314Packages.pynvml
- nvitop
- python314Packages.gpustat
- python314Packages.scalene
- scalene
- python313Packages.scalene
- whichllm
- gwe
- python313Packages.dvclive
- python314Packages.dvclive
- python313Packages.codecarbon
- python314Packages.codecarbon
- python314Packages.pytorch-bench
- python313Packages.pytorch-bench
- python313Packages.mmengine
- python313Packages.mmcv

---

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

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

python314Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmpanacq6gu...
= 1 failed, 767 passed, 121 skipped, 118 deselected, 448 warnings in 239.78s (0:03:59) =</pre>
