From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: 0.9.0 -> 1.0.0
Date: Fri, 13 Nov 2026 13:30:14 +0000
Message-ID: <587662.c6854371685@nixpkgs.nixlore.dev>
In-Reply-To: <587662@nixpkgs.nixlore.dev>
References: <587662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587662#issuecomment-6854371685
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587662`
Commit: `6c6c43eaaab179bc84a28a3d2d507b370ebb88d3`

---
### `aarch64-darwin`

  ❌ 26 packages failed to build:

- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_8-full
- auto-editor
- llama-cpp
- llama-cpp-vulkan
- git-sim
- manim
- manim-slides
- printrun
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pytmx
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pytmx
- python313Packages.gdsfactory
- restream
- szurubooru.server
- ramalama
- whisper-cpp
- whisper-cpp-vulkan
- tone

---

llama-cpp
<pre>56/58 Test #54: test-tiled-mulmat .....................   Passed  116.23 sec
57/58 Test #35: test-llama-context ....................   Passed  126.86 sec
58/58 Test #38: test-jinja-py .........................   Passed  155.11 sec

98% tests passed, 1 tests failed out of 58

Label Time Summary:
behavior                  = 117.21 sec*proc (39 tests)
behavior backend          =   0.22 sec*proc (1 test)
main                      =   5.58 sec*proc (4 tests)
main behavior backend     = 284.77 sec*proc (7 tests)
model behavior            =  83.85 sec*proc (4 tests)
model behavior backend    =   0.20 sec*proc (1 test)
python behavior           = 157.05 sec*proc (2 tests)

Total Test time (real) = 162.42 sec

The following tests FAILED:
	 40 - test-kv-cache-scales (Failed)                     python behavior
Errors while running CTest</pre>

llama-cpp-vulkan
<pre>43/58 Test #57: test-backend-sampler ..................   Passed    0.30 sec
      Start 59: test-mtmd-c-api
44/58 Test #59: test-mtmd-c-api .......................   Passed    0.24 sec
      Start 60: test-mtmd-impl
45/58 Test #58: test-host-buffer-release ..............   Passed    0.64 sec
      Start 61: test-gguf-model-data
46/58 Test #31: test-fp8-kv ...........................   Passed   13.90 sec
      Start 62: test-quant-type-selection
47/58 Test #60: test-mtmd-impl ........................   Passed    8.27 sec
      Start 63: test-gguf
48/58 Test #50: test-model-resolution .................   Passed   17.60 sec
      Start 64: test-alloc
49/58 Test #64: test-alloc ............................   Passed    0.20 sec
50/58 Test #63: test-gguf .............................   Passed    1.32 sec
51/58 Test #51: test-opt ..............................   Passed   20.05 sec
52/58 Test #25: test-chat .............................   Passed   29.31 sec
53/58 Test #30: test-fp8-requantize ...................   Passed   29.61 sec
54/58 Test #61: test-gguf-model-data ..................   Passed   18.13 sec
55/58 Test #62: test-quant-type-selection .............   Passed   54.10 sec
56/58 Test #54: test-tiled-mulmat .....................   Passed   82.51 sec</pre>
