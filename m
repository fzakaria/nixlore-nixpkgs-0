From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvidia-ml-py: 13.590.48 -> 13.595.45
Date: Mon, 23 Mar 2026 16:39:25 +0000
Message-ID: <502525.c4112030938@nixpkgs.nixlore.dev>
In-Reply-To: <502525@nixpkgs.nixlore.dev>
References: <502525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502525#issuecomment-4112030938
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502525`
Commit: `82bef9afb3da146b46718a62d2e735a55f8d25d9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- xpraWithNvenc
- xpraWithNvenc.dist

  :white_check_mark: 41 packages built:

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
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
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

  :white_check_mark: 37 packages built:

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
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py.dist
- python314Packages.pynvml
- python314Packages.pynvml.dist
- python314Packages.pytorch-bench
- python314Packages.pytorch-bench.dist

---
### `x86_64-darwin`

  :white_check_mark: 22 packages built:

- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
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

  :x: 8 packages failed to build:

- exo
- exo.dist
- python313Packages.mmcv
- python313Packages.mmcv.dist
- python313Packages.mmengine
- python313Packages.mmengine.dist
- python314Packages.mmcv
- python314Packages.mmcv.dist

  :white_check_mark: 26 packages built:

- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.dvclive
- python313Packages.dvclive.dist
- python313Packages.gpustat
- python313Packages.gpustat.dist
- python313Packages.nvidia-ml-py
- python313Packages.nvidia-ml-py.dist
- python313Packages.pynvml
- python313Packages.pynvml.dist
- python313Packages.pytorch-bench
- python313Packages.pytorch-bench.dist
- python314Packages.dvclive
- python314Packages.dvclive.dist
- python314Packages.gpustat
- python314Packages.gpustat.dist
- python314Packages.mmengine
- python314Packages.mmengine.dist
- python314Packages.nvidia-ml-py
- python314Packages.nvidia-ml-py.dist
- python314Packages.pynvml
- python314Packages.pynvml.dist
- python314Packages.pytorch-bench
- python314Packages.pytorch-bench.dist

---

Error logs: `x86_64-linux`

xpraWithNvenc
<pre>
/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/h0ip0h6qp7kc2wm7mwjaglkxxbzmjri4-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/RGBX_to_RGB.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---

Error logs: `aarch64-linux`

xpraWithNvenc
<pre>
/nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/bits/stdio2.h(305): error: linkage specification is incompatible with previous &quot;fgets&quot; (declared at line 654 of /nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/stdio.h)
  fgets (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s, int __n,
  ^

/nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/bits/stdio2.h(322): error: linkage specification is incompatible with previous &quot;fread&quot; (declared at line 728 of /nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/stdio.h)
  fread (void * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __ptr,
  ^

/nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/bits/stdio2.h(342): error: linkage specification is incompatible with previous &quot;fgets_unlocked&quot; (declared at line 677 of /nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/stdio.h)
  fgets_unlocked (char * __restrict const __attribute__ ((__pass_object_size__ (2 &gt; 1))) __s,
  ^

/nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/bits/stdio2.h(362): error: linkage specification is incompatible with previous &quot;fread_unlocked&quot; (declared at line 756 of /nix/store/af6wnwc917nc0625cswwrx490nqp6q6l-glibc-2.42-51-dev/include/stdio.h)
  fread_unlocked (void * __restrict const __attribute__ ((__pass_object_size__ (0))) __ptr,
  ^

21 errors detected in the compilation of &quot;fs/share/xpra/cuda/BGRX_to_RGB.cu&quot;.

failed to rebuild the cuda kernels [&#x27;XRGB_to_NV12&#x27;, &#x27;XRGB_to_YUV444&#x27;, &#x27;BGRX_to_NV12&#x27;, &#x27;BGRX_to_YUV444&#x27;, &#x27;BGRX_to_RGB&#x27;, &#x27;RGBX_to_RGB&#x27;, &#x27;RGBA_to_RGBAP&#x27;, &#x27;BGRA_to_RGBAP&#x27;]</pre>

---

Error logs: `aarch64-darwin`

python313Packages.mmengine
<pre>tests/test_hooks/test_prepare_tta_hook.py .....                          [ 31%]
tests/test_hooks/test_profiler_hook.py ......ssss                        [ 32%]
tests/test_hooks/test_runtime_info_hook.py .........                     [ 33%]
tests/test_hooks/test_sampler_seed_hook.py .                             [ 33%]
tests/test_hub/test_hub.py ss                                            [ 33%]
tests/test_logging/test_history_buffer.py ..........                     [ 35%]
tests/test_logging/test_logger.py ............                           [ 36%]
tests/test_logging/test_message_hub.py ............                      [ 38%]
tests/test_model/test_averaged_model.py .......                          [ 39%]
tests/test_model/test_base_model/test_base_model.py s...s............... [ 41%]
.................                                                        [ 43%]
tests/test_model/test_base_model/test_data_preprocessor.py ....          [ 44%]
tests/test_model/test_base_module.py .....                               [ 44%]
tests/test_model/test_efficient_conv_bn_eval.py .                        [ 45%]
tests/test_model/test_model_utils.py ..                                  [ 45%]
tests/test_model/test_test_aug_time.py ..                                [ 45%]
tests/test_model/test_wrappers/test_model_wrapper.py sssssss             [ 46%]
tests/test_optim/test_optimizer/test_optimizer.py ....s..........        [ 48%]
Read from remote host 91.224.148.58: Connection reset by peer
client_loop: send disconnect: Broken pipe</pre>
