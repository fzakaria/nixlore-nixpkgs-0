From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.15.0 -> 1.15.1
Date: Wed, 16 Sep 2026 20:05:02 +0000
Message-ID: <564001.c5703769712@nixpkgs.nixlore.dev>
In-Reply-To: <564001@nixpkgs.nixlore.dev>
References: <564001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564001#issuecomment-5703769712
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564001`
Commit: `59666d238e9f0cb355a40c223f641b696e7e29cc`

---
### `x86_64-linux`

  ✅ 25 packages built:

- faiss
- python313Packages.autofaiss
- python313Packages.faiss-cpu
- python313Packages.faiss
- faissWithCuda
- colmap
- colmapWithCuda
- python314Packages.faiss
- python314Packages.faiss-cpu
- python313Packages.pytorch-metric-learning
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.autofaiss
- python313Packages.colbert-ai
- python314Packages.pytorch-metric-learning
- turingdb
- python314Packages.colbert-ai
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.whisperx
- whisperx
- python314Packages.pyannote-audio
- python314Packages.whisperx
- whisper-ctranslate2
- python314Packages.txtai
- python313Packages.txtai

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- colmap
- colmapWithCuda

  ✅ 22 packages built:

- faiss
- python314Packages.faiss
- python314Packages.faiss-cpu
- python313Packages.faiss
- python313Packages.faiss-cpu
- faissWithCuda
- python314Packages.colbert-ai
- python313Packages.autofaiss
- python313Packages.colbert-ai
- python314Packages.autofaiss
- python314Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning
- python314Packages.llama-index-vector-stores-faiss
- python314Packages.txtai
- python313Packages.txtai
- python313Packages.pyannote-audio
- python313Packages.whisperx
- python314Packages.pyannote-audio
- whisper-ctranslate2
- python314Packages.whisperx
- python313Packages.llama-index-vector-stores-faiss
- whisperx

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- colmap

  ✅ 20 packages built:

- faiss
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.colbert-ai
- python313Packages.pytorch-metric-learning
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.autofaiss
- python314Packages.colbert-ai
- python313Packages.autofaiss
- python314Packages.pytorch-metric-learning
- turingdb
- python314Packages.llama-index-vector-stores-faiss
- python313Packages.llama-index-vector-stores-faiss
- python314Packages.pyannote-audio
- python314Packages.whisperx
- whisper-ctranslate2
- python313Packages.pyannote-audio
- whisperx
- python313Packages.whisperx

---

colmap
<pre>139/149 Test #149: util/opengl_utils_test ..............................   Passed    0.06 sec
140/149 Test #121: scene/synthetic_test ................................   Passed    0.32 sec
141/149 Test #146: util/threading_test .................................   Passed    0.13 sec
142/149 Test #133: sfm/incremental_mapper_test .........................   Passed    0.50 sec
143/149 Test #130: sfm/global_mapper_test ..............................   Passed    0.61 sec
144/149 Test   #1: controllers/automatic_reconstruction_test ...........   Passed    4.59 sec
145/149 Test #140: util/file_test ......................................   Passed    3.07 sec
146/149 Test   #4: controllers/incremental_pipeline_test ...............   Passed    4.89 sec
147/149 Test  #47: feature/aliked_test .................................   Passed    6.39 sec
148/149 Test #102: retrieval/visual_index_test .........................   Passed    6.15 sec
149/149 Test  #48: feature/onnx_matchers_test ..........................   Passed    7.40 sec

99% tests passed, 1 tests failed out of 149

Total Test time (real) =   7.88 sec

The following tests FAILED:
         91 - optim/least_absolute_deviations_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

colmapWithCuda
<pre>[ 53%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_fixed_point_score.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_jtjnjtr_direct.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_res_jac.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_res_jac_first.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_score.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_jtjnjtr_direct.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_res_jac.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_res_jac_first.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_score.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_jtjnjtr_direct.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_res_jac.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_res_jac_first.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_score.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/shared_indices.cu.o
[ 55%] Building CXX object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/solver.cc.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/solver_tools.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/sort_indices.cu.o
[ 56%] Linking CXX static library libcaspar_lib_core.a
[ 56%] Built target caspar_lib_core
make: *** [Makefile:146: all] Error 2</pre>

---

colmap
<pre>copying path &#x27;/nix/store/kg1nlmmvg7i9rfbfda7z2bvgl25zlhbd-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/c4i89fi5r17cdp3yb9hf82zs4xajdw90-cgal-6.2.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/xl74h3nsrc3zkn0asgccqhv4il7iyg6v-libice-1.1.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/74ig350n79ldfl23vvyj91f1zvvacl8h-metis-5.2.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/1avxi3j5kzxav5qrdm51xwj7kygc0k23-mpfr-4.2.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hjdqm6lcfn3f2dlj1kzkmnqhfr334rmm-onnxruntime-1.27.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bmg5mlxnmzk9y74il080b2ks3a5jkjjm-qtbase-5.15.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jmgfy9dvda58w6w32fz335nnlpg496hl-suitesparse-7.10.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/2wihgp7bmh6v9fzzjdb86i2cd66zb9ap-libsm-1.2.6-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/m3pf6wzgzas1pqxvg5ivsyl5r87cdzc9-glew-2.3.1-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/i6y8qj7anyvcw63bypbnzmz7l679p5zl-glew-2.3.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bkb5gj619mhyi9m4wwfbd6ncda48qxb0-qtbase-5.15.19-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/69f4f5jdr1lp4w2lj6a7lf94rg19y6g8-qtsvg-5.15.19&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0sk1wbh1qvw67gqp4j9nl1acd144hlv6-ceres-solver-2.2.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lykyrm5mnzvgw8028qygpfl9awcwvgvj-suitesparse-7.10.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9k1xy0jipxd3zf1n35h4k88jj09la4r7-qtsvg-5.15.19-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/fzms0x7dvq82khvxd8f1awjyyxy72v7m-qtbase-5.15.19-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/wdmqhfq17d724xbsqks6j4hll64jwj99-ceres-solver-2.2.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/yj844y977dzmjmrxlk1i8p53y8rgpqcy-qtsvg-5.15.19-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3rglxpf5lbaaisi9cpggiz5g2iyslm9g-wrap-qt5-apps-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>
