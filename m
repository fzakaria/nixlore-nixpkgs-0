From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.590.44 -> 13.590.48
Date: Wed, 28 Jan 2026 20:05:32 +0000
Message-ID: <484778.c3813629810@nixpkgs.nixlore.dev>
In-Reply-To: <484778@nixpkgs.nixlore.dev>
References: <484778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484778#issuecomment-3813629810
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 484778`
Commit: `e61744a0ca6ab612a69e4166daa0fdbb5834a959`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 35 packages built:

- exo
- exo.dist
- gwe
- nvitop
- nvitop.dist
- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- scalene (python313Packages.scalene)
- scalene.dist (python313Packages.scalene.dist)
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py.dist
- python314Packages.pynvml
- python314Packages.pynvml.dist
- python314Packages.pytorch-bench
- python314Packages.pytorch-bench.dist
- python314Packages.scalene
- python314Packages.scalene.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 31 packages built:

- exo
- exo.dist
- gwe
- nvitop
- nvitop.dist
- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py.dist
- python314Packages.pynvml
- python314Packages.pynvml.dist
- python314Packages.pytorch-bench
- python314Packages.pytorch-bench.dist

---
### `x86_64-darwin`

  :white_check_mark: 26 packages built:

- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py.dist
- python314Packages.pynvml
- python314Packages.pynvml.dist
- python314Packages.pytorch-bench
- python314Packages.pytorch-bench.dist

---
### `aarch64-darwin`

  :white_check_mark: 28 packages built:

- exo
- exo.dist
- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py.dist
- python314Packages.pynvml
- python314Packages.pynvml.dist
- python314Packages.pytorch-bench
- python314Packages.pytorch-bench.dist

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/rwalsamz4246k8f1zzxa54qx7w3fbzdg-glibc-2.42-47-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/XRGB_to_NV12.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---

Error logs: `aarch64-linux`

xpraWithNvenc
<pre>
/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/5d312v017ffzy1w5bbgdb82hikmc88g3-glibc-2.42-47-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRA_to_RGBAP.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>
