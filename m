From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.610.43 -> 13.615.71
Date: Sun, 11 Oct 2026 14:35:10 +0000
Message-ID: <571951.c6110114045@nixpkgs.nixlore.dev>
In-Reply-To: <571951@nixpkgs.nixlore.dev>
References: <571951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571951#issuecomment-6110114045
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

- python313Packages.bentoml
- openllm
- python314Packages.bentoml

  ❌ 1 package failed to build:

- xpraWithNvenc

  ✅ 22 packages built:

- python313Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py
- nvitop
- python314Packages.pynvml
- python313Packages.pynvml
- python313Packages.gpustat
- python314Packages.gpustat
- python314Packages.scalene
- scalene
- python313Packages.scalene
- whichllm
- python314Packages.codecarbon
- python314Packages.pytorch-bench
- python313Packages.codecarbon
- python313Packages.pytorch-bench
- python314Packages.dvclive
- python313Packages.dvclive
- python314Packages.mmcv
- python314Packages.mmengine
- python313Packages.mmcv
- python313Packages.mmengine
- gwe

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

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBX_to_RGB.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
