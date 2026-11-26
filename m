From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 1.0.0 -> 1.1.0
Date: Thu, 26 Nov 2026 20:52:03 +0000
Message-ID: <593663.c7203152750@nixpkgs.nixlore.dev>
In-Reply-To: <593663@nixpkgs.nixlore.dev>
References: <593663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593663#issuecomment-7203152750
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593663`
Commit: `4af7dcfe45b2585e7c1b00f2f33cc9aa7719f765`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- llama-cpp-cuda
- llama-cpp-sycl

  ✅ 49 packages built:

- hyprwhspr-rs
- llama-cpp
- galene-stt
- llama-cpp-vulkan
- ffmpeg_8-full
- ollaya
- ffmpeg-full (ffmpeg_9-full)
- imagination
- oven-media-engine
- displaycal
- printrun
- escrotum
- midivisualizer
- giph
- python313Packages.pyglet
- handbrake
- python313Packages.moderngl-window
- ffcast
- python314Packages.pyglet
- python314Packages.moderngl-window
- python313Packages.pytmx
- python314Packages.pytmx
- llama-cpp-rocm
- restream
- python314Packages.pyrender
- python314Packages.manimgl
- manim
- python314Packages.manim
- peek
- whisper-cpp
- whisper-cpp-vulkan
- python313Packages.pyrender
- git-sim
- wlr-layout-ui
- manim-slides
- szurubooru.server
- vicinae
- python313Packages.vmas
- ramalama
- python314Packages.vmas
- tdarr
- auto-editor
- python313Packages.gdsfactory
- python313Packages.manimgl
- kdePackages.kdenlive
- python313Packages.manim
- tone
- rofi-screenshot
- liquidsoap

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- llama-cpp-cuda

  ✅ 48 packages built:

- displaycal
- escrotum
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_8-full
- galene-stt
- giph
- ffcast
- handbrake
- llama-cpp
- midivisualizer
- printrun
- llama-cpp-vulkan
- imagination
- hyprwhspr-rs
- ollaya
- python313Packages.pyglet
- python313Packages.pytmx
- oven-media-engine
- auto-editor
- python314Packages.moderngl-window
- python314Packages.pyglet
- peek
- python313Packages.moderngl-window
- python314Packages.pytmx
- python313Packages.pyrender
- python314Packages.pyrender
- restream
- python313Packages.vmas
- python314Packages.vmas
- python313Packages.gdsfactory
- szurubooru.server
- whisper-cpp
- whisper-cpp-vulkan
- wlr-layout-ui
- rofi-screenshot
- tdarr
- ramalama
- vicinae
- tone
- kdePackages.kdenlive
- liquidsoap
- python314Packages.manimgl
- python314Packages.manim
- git-sim
- manim-slides
- manim
- python313Packages.manim
- python313Packages.manimgl

---
### `aarch64-darwin`

  ✅ 28 packages built:

- llama-cpp-vulkan
- llama-cpp
- whisper-cpp
- whisper-cpp-vulkan
- galene-stt
- ffmpeg-full (ffmpeg_9-full)
- python313Packages.pyglet
- python313Packages.moderngl-window
- ffmpeg_8-full
- python314Packages.pyglet
- python314Packages.moderngl-window
- python313Packages.pytmx
- restream
- printrun
- python314Packages.pytmx
- ramalama
- python313Packages.gdsfactory
- vicinae
- python314Packages.manim
- python314Packages.manimgl
- git-sim
- manim
- python313Packages.manim
- python313Packages.manimgl
- tone
- manim-slides
- auto-editor
- szurubooru.server

---

llama-cpp-cuda
<pre>[279/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn-tile.cu.o
[280/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fill.cu.o
[281/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/dsv4-hc.cu.o
[282/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fp8.cu.o
[283/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/concat.cu.o
[284/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv2d.cu.o
[285/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/im2col.cu.o
[286/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/gla.cu.o
[287/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fwht.cu.o
[288/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cpy.cu.o
[289/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/convert.cu.o
[290/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/gated-delta-net-mma.cu.o
[291/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv3d.cu.o
[292/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/gated_delta_net.cu.o
[293/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cumsum.cu.o
[294/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/getrows.cu.o
[295/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/binbcast.cu.o
[296/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/argsort.cu.o
[297/762] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn.cu.o
ninja: build stopped: subcommand failed.</pre>

llama-cpp-sycl
<pre>55/58 Test #30: test-fp8-requantize ...................   Passed    1.93 sec
56/58 Test #52: test-opt ..............................   Passed    2.25 sec
57/58 Test #35: test-llama-context ....................   Passed    5.74 sec
58/58 Test #50: test-quantize-target ..................   Passed   27.04 sec

98% tests passed, 1 tests failed out of 58

Label Time Summary:
behavior                  =  11.39 sec*proc (39 tests)
behavior backend          =   0.01 sec*proc (1 test)
main                      =   1.65 sec*proc (5 tests)
main behavior backend     =  40.23 sec*proc (8 tests)
model behavior            =   0.05 sec*proc (4 tests)
model behavior backend    =   0.01 sec*proc (1 test)

Total Test time (real) =  27.07 sec

The following tests FAILED:
	 62 - test-mtmd-impl (Failed)                           behavior
Errors while running CTest</pre>

---

llama-cpp-cuda
<pre>[169/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/concat.cu.o
[170/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cross-entropy-loss.cu.o
[171/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/diag.cu.o
[172/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/dsv4-hc.cu.o
[173/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn-tile.cu.o
[174/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fill.cu.o
[175/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fp8.cu.o
[176/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv2d.cu.o
[177/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cpy.cu.o
[178/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/convert.cu.o
[179/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/conv3d.cu.o
[180/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fwht.cu.o
[181/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/gated_delta_net.cu.o
[182/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/gated-delta-net-mma.cu.o
[183/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/cumsum.cu.o
[184/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/getrows.cu.o
[185/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/binbcast.cu.o
[186/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/argsort.cu.o
[187/648] Building CUDA object ggml/src/ggml-cuda/CMakeFiles/ggml-cuda.dir/fattn.cu.o
ninja: build stopped: subcommand failed.</pre>
