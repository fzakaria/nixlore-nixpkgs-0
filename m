From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faiss: 1.14.1 -> 1.14.2
Date: Mon, 25 May 2026 19:46:47 +0000
Message-ID: <524120.c4536801522@nixpkgs.nixlore.dev>
In-Reply-To: <524120@nixpkgs.nixlore.dev>
References: <524120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524120#issuecomment-4536801522
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524120`
Commit: `6dd5a5d1bc84e365d79bcef174d7f8610434b65d`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- colmap
- colmapWithCuda
- faiss
- faissWithCuda
- python313Packages.autofaiss
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.pytorch-metric-learning
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.autofaiss
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pyannote-audio
- python314Packages.pytorch-metric-learning
- python314Packages.txtai
- python314Packages.whisperx
- turingdb
- whisper-ctranslate2

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- colmap
- colmapWithCuda

  :white_check_mark: 20 packages built:

- faiss
- faissWithCuda
- python313Packages.autofaiss
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.pytorch-metric-learning
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.autofaiss
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pyannote-audio
- python314Packages.pytorch-metric-learning
- python314Packages.txtai
- python314Packages.whisperx
- whisper-ctranslate2

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- colmap

  :white_check_mark: 7 packages built:

- faiss
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.pytorch-metric-learning
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pytorch-metric-learning

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- colmap

  :white_check_mark: 18 packages built:

- faiss
- python313Packages.autofaiss
- python313Packages.colbert-ai
- python313Packages.faiss
- python313Packages.faiss-cpu
- python313Packages.llama-index-vector-stores-faiss
- python313Packages.pyannote-audio
- python313Packages.pytorch-metric-learning
- whisperx (python313Packages.whisperx)
- python314Packages.autofaiss
- python314Packages.colbert-ai
- python314Packages.faiss
- python314Packages.faiss-cpu
- python314Packages.pyannote-audio
- python314Packages.pytorch-metric-learning
- python314Packages.whisperx
- turingdb
- whisper-ctranslate2

---

colmap
<pre>136/146 Test #143: util/threading_test .................................   Passed    0.28 sec
137/146 Test #146: util/opengl_utils_test ..............................   Passed    0.16 sec
138/146 Test #130: sfm/incremental_mapper_test .........................   Passed    1.04 sec
139/146 Test   #1: controllers/automatic_reconstruction_test ...........   Passed    8.54 sec
140/146 Test #127: sfm/global_mapper_test ..............................   Passed    2.05 sec
141/146 Test   #4: controllers/incremental_pipeline_test ...............   Passed    9.93 sec
142/146 Test #137: util/file_test ......................................   Passed    3.12 sec
143/146 Test  #99: retrieval/visual_index_test .........................   Passed    5.67 sec
144/146 Test  #83: mvs/meshing_test ....................................   Passed    7.11 sec
145/146 Test  #48: feature/onnx_matchers_test ..........................   Passed    8.95 sec
146/146 Test  #47: feature/aliked_test .................................   Passed    9.39 sec

99% tests passed, 1 tests failed out of 146

Total Test time (real) =  12.23 sec

The following tests FAILED:
         26 - estimators/rotation_averaging_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

colmapWithCuda
<pre>137/147 Test #131: sfm/incremental_mapper_test .........................   Passed    0.62 sec
138/147 Test   #9: controllers/global_pipeline_test ....................   Passed    2.35 sec
139/147 Test   #3: controllers/hierarchical_pipeline_test ..............   Passed    2.37 sec
140/147 Test #128: sfm/global_mapper_test ..............................   Passed    0.88 sec
141/147 Test   #1: controllers/automatic_reconstruction_test ...........   Passed    4.57 sec
142/147 Test #138: util/file_test ......................................   Passed    3.08 sec
143/147 Test   #4: controllers/incremental_pipeline_test ...............   Passed    5.96 sec
144/147 Test  #47: feature/aliked_test .................................   Passed    6.27 sec
145/147 Test  #48: feature/onnx_matchers_test ..........................   Passed    7.40 sec
146/147 Test #100: retrieval/visual_index_test .........................   Passed    8.01 sec
147/147 Test  #83: mvs/meshing_test ....................................   Passed   11.12 sec

99% tests passed, 1 tests failed out of 147

Total Test time (real) =  12.18 sec

The following tests FAILED:
         26 - estimators/rotation_averaging_test (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

---

colmap
<pre>copying path &#x27;/nix/store/h7ybis29gsrmsl2kg02mk67clsfbnf01-libsm-1.2.6-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/vr26cwlqjgc5fw0iw0qb0qbvq0j5nb4b-pcre2-10.46-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rklb68hhi8j2f0g6y2anlz81lw47xqx6-ptex-2.4.2-lib&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/p1gc2yzkv9940phryxbv4qlb3ia9nshv-sqlite-3.51.2-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/20lzxc1dgh0xpm6604xqdjib4b36bdvl-glew-2.2.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8hk8spjkkzi1qrrqy2qv7fh658cnca0x-opencolorio-2.5.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/rq5i12h1b305ami4gsgwyws40if1mj5j-suitesparse-5.13.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/wr1d3bssqf5mgh9zgf9pgm9nms1vn2lz-boost-1.89.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/4n81ivpa1wk2blrhz5d53hzdnz3cizx2-sqlite-3.51.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/aigif19rhx1yj673nr7kjxydsysdw6yp-pcre2-10.46-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8c72qc6fj1rfr5hnvird8ia8k5143rdk-ceres-solver-2.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/nvghvv536r9hdv9f4zv1a9bffkzi1smp-suitesparse-5.13.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/a1pyv6i3nk3k4fz60w9wivx6xs4x1bwg-qtbase-5.15.18-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/qld5gn2vlsr0jfb0l3h8pky9gkwr35ld-ceres-solver-2.1.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/9wrwbg0bmmxnnmpq7w0wyspjsi4wc0b8-openimageio-3.1.13.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hip45bh1762lrrl9qyn3k509p5j68crs-openimageio-3.1.13.1-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/g7ckjm78ms56z1bpzw0431wg3di11y9y-onnxruntime-1.24.4-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/w0ysw53qxy3ypdhiqi9gd8r6g6avxgxg-openimageio-3.1.13.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/92hjwrfc0k4vzywhasqxypyar8cnwpn2-wrap-qt5-apps-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/6fgv034xhyjl7wbyzy6qa14866cv4k30-cgal-6.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>

---

colmap
<pre>copying path &#x27;/nix/store/py2j3i67pywazyqfaya1m0wg9qbv3k3m-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0hzmsbn5h50x7iyz1h5svbr68hppyicy-sqlite-3.51.2-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/dpw59gh5c6c3hgg83bygh4lbz4shwq9l-yaml-cpp-0.8.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lj773k1dkd7rrnrf0f05v43kwwbzlv4j-zstd-1.5.7-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/190k32y5nxzc634k1kann0gcjs8a3lss-suitesparse-5.13.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/jg2ki5fvwby45jdv5qmwmn6808gfvvks-zstd-1.5.7-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/hkyi5gi52z06hyfpcr73pc0wxdm2hx22-sqlite-3.51.2-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5i1l89nnkrns3qqh7j2jfzp0y33xz3s3-opencolorio-2.5.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/bcpqchwm61ahsdv85n9xv0yqajvhm55r-ceres-solver-2.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/d9l3g2xd0s4f1hlypp1spw8zcglf5c21-suitesparse-5.13.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/z43571apx58qpq4kdz207f4vcbbzd6nj-curl-8.20.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/r0wgjmbrh02k7jrwzxl22p12v631m4bm-qtbase-5.15.18-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/ln1b5j2fq979nzj4ajrvgvsxpqkhscsd-openimageio-3.1.13.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/yv2ihzg5sx3hns3hn9zximd307bcyg0g-ceres-solver-2.1.0-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/cj6bzk76zpkrdcz240c5fzjsm5i9iz0l-openimageio-3.1.13.1-bin&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/0v19nyyq1ha6i3z6fpv1767n6dp3in4r-wrap-qt5-apps-hook&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/3y988mvjvwy5gj0q7hjaqbigql1mmxyx-openimageio-3.1.13.1-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/lzjkay223p3b3vzfdrj1vw8lf6qrc44d-cgal-6.1.1&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/8gddvwngibrnjzpgzbqxkcxxsik9cssp-onnxruntime-1.24.4&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/c0ca9n49hfxml07hlhqwzddyxg5i4iyf-onnxruntime-1.24.4-dev&#x27; from &#x27;https://cache.nixos.org&#x27;...</pre>
