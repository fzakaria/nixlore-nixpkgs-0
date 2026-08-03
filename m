From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.14.2 -> 1.14.3
Date: Mon, 03 Aug 2026 19:30:19 +0000
Message-ID: <523066.c5170829753@nixpkgs.nixlore.dev>
In-Reply-To: <523066@nixpkgs.nixlore.dev>
References: <523066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523066#issuecomment-5170829753
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523066`
Commit: `f3b65469de837f0ec01fa8ca867acb9c4f74f778`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- faissWithCuda
- python313Packages.autofaiss
- python314Packages.autofaiss

  :white_check_mark: 21 packages built:

- colmap
- colmapWithCuda
- faiss
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.pytorch-metric-learning
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pyannote-audio
- python314Packages.pytorch-metric-learning
- python314Packages.txtai
- python314Packages.whisperx
- turingdb
- whisper-ctranslate2
- whisperx

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- python313Packages.autofaiss
- python313Packages.pyannote-audio
- python313Packages.txtai
- python313Packages.whisperx
- python314Packages.autofaiss
- python314Packages.pyannote-audio
- python314Packages.txtai
- python314Packages.whisperx
- whisper-ctranslate2
- whisperx

  :white_check_mark: 13 packages built:

- colmap
- colmapWithCuda
- faiss
- faissWithCuda
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pytorch-metric-learning
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pytorch-metric-learning

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- colmap
- faiss
- python313Packages.autofaiss
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.pytorch-metric-learning
- python313Packages.whisperx
- python314Packages.autofaiss
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pyannote-audio
- python314Packages.pytorch-metric-learning
- python314Packages.whisperx
- turingdb
- whisper-ctranslate2
- whisperx

---

faissWithCuda
<pre>[ 20%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/utils/warpselect/WarpSelectFloatT2048.cu.o
[ 20%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_1024_8.cu.o
[ 20%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_1_1.cu.o
[ 20%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_128_3.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_256_4.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_32_2.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_512_8.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_128_64_3.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuIPDistance_64_2048_8.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuL2Distance_128_1024_8.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuL2Distance_128_1_1.cu.o
[ 23%] Building CUDA object faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/template_faissgpuCodec01_faissgpuL2Distance_128_128_3.cu.o
g++: internal compiler error: Segmentation fault signal terminated program cc1plus
Please submit a full bug report, with preprocessed source (by using -freport-bug).
See &lt;https://gcc.gnu.org/bugs/&gt; for instructions.
make[3]: *** [faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/build.make:168: faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/GpuIndexFlat.cu.o] Error 4
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:486: faiss/gpu/CMakeFiles/faiss_gpu_objs.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:333: faiss/CMakeFiles/faiss.dir/rule] Error 2
make: *** [Makefile:169: faiss] Error 2</pre>

python313Packages.autofaiss
<pre>adding &#x27;tests/unit/test_utils.py&#x27;
adding &#x27;tests/unit/test_version.py&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/METADATA&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/WHEEL&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/entry_points.txt&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/top_level.txt&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built autofaiss-2.18.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/autofaiss-2.18.0...OK
Repacking wheel as ./autofaiss-2.18.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for autofaiss-2.18.0-py3-none-any.whl
  - pandas&lt;3,&gt;=1.1.5 not satisfied by version 3.0.4</pre>

---

python313Packages.autofaiss
<pre>adding &#x27;tests/unit/test_scoring_tuning.py&#x27;
adding &#x27;tests/unit/test_utils.py&#x27;
adding &#x27;tests/unit/test_version.py&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/METADATA&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/WHEEL&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/entry_points.txt&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/top_level.txt&#x27;
adding &#x27;autofaiss-2.18.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built autofaiss-2.18.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/autofaiss-2.18.0...OK
Repacking wheel as ./autofaiss-2.18.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for autofaiss-2.18.0-py3-none-any.whl
  - pandas&lt;3,&gt;=1.1.5 not satisfied by version 3.0.4</pre>

---

faiss
<pre>[ 93%] Building CXX object faiss/CMakeFiles/faiss.dir/utils/simd_impl/distances_aarch64.cpp.o
[ 93%] Building CXX object faiss/CMakeFiles/faiss.dir/utils/hamming_distance/hamming_neon.cpp.o
[100%] Building CXX object faiss/CMakeFiles/faiss.dir/utils/simd_impl/partitioning_neon.cpp.o
[100%] Building CXX object faiss/CMakeFiles/faiss.dir/utils/distances_fused/simdlib_based_neon.cpp.o
[100%] Building CXX object faiss/CMakeFiles/faiss.dir/utils/simd_impl/rabitq_neon.cpp.o
[100%] Linking CXX static library libfaiss.a
[100%] Built target faiss
[  0%] Compiling MetalDistance.metal -&gt; .air
[  0%] Building CXX object faiss/python/CMakeFiles/faiss_python_callbacks.dir/python_callbacks.cpp.o
[  5%] Swig compile swigfaiss.swig for python
error: tool &#x27;metal&#x27; not found
make[3]: *** [faiss/gpu_metal/CMakeFiles/metal_shaders.dir/build.make:77: faiss/gpu_metal/MetalDistance.air] Error 1
make[2]: *** [CMakeFiles/Makefile2:498: faiss/gpu_metal/CMakeFiles/metal_shaders.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
[ 88%] Built target faiss
[ 88%] Linking CXX static library libfaiss_python_callbacks.a
[ 88%] Built target faiss_python_callbacks
[ 88%] Built target swigfaiss_swig_compilation
make[1]: *** [CMakeFiles/Makefile2:540: faiss/python/CMakeFiles/swigfaiss.dir/rule] Error 2
make: *** [Makefile:260: swigfaiss] Error 2</pre>
