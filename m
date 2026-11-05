From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 0.8.0 -> 0.9.0
Date: Thu, 05 Nov 2026 20:25:20 +0000
Message-ID: <583290.c6668434574@nixpkgs.nixlore.dev>
In-Reply-To: <583290@nixpkgs.nixlore.dev>
References: <583290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583290#issuecomment-6668434574
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583290`
Commit: `93447c33faf58ec72d5e0f95eabba1aad1ed4bc9`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- llama-cpp-sycl

  ✅ 50 packages built:

- llama-cpp
- llama-cpp-cuda
- llama-cpp-rocm
- llama-cpp-vulkan
- hyprwhspr-rs
- ffmpeg_8-full
- ffmpeg-full (ffmpeg_9-full)
- midivisualizer
- giph
- imagination
- displaycal
- oven-media-engine
- ollaya
- escrotum
- python314Packages.manim
- auto-editor
- handbrake
- python314Packages.moderngl-window
- python314Packages.pyglet
- python313Packages.pyglet
- python313Packages.moderngl-window
- manim-slides
- restream
- python314Packages.pytmx
- python313Packages.pytmx
- python313Packages.gdsfactory
- git-sim
- szurubooru.server
- kdePackages.kdenlive
- whisper-cpp
- python313Packages.manimgl
- tone
- whisper-cpp-vulkan
- peek
- wlr-layout-ui
- python314Packages.pyrender
- manim
- ramalama
- printrun
- python313Packages.manim
- python314Packages.manimgl
- ffcast
- rofi-screenshot
- python313Packages.pyrender
- tdarr-node
- tdarr-server
- tdarr
- python314Packages.vmas
- liquidsoap
- python313Packages.vmas

---

llama-cpp-sycl
<pre>deepseek-moe.gguf          OK        OK      OK          OK    OK    OK      OK      OK    OK    OK    OK    OK    OK       SKIP          SKIP      SKIP            SKIP    SKIP
deepseek2-moe.gguf         OK        OK      OK          OK    OK    OK      OK      OK    OK    OK    OK    OK    OK       SKIP          SKIP      SKIP            SKIP    SKIP
deepseek32-moe.gguf        OK        OK      OK          OK    OK    OK      OK      OK    OK    OK    OK    OK    OK       SKIP          SKIP      SKIP            SKIP    SKIP

98% tests passed, 1 tests failed out of 52

Label Time Summary:
behavior                  = 112.79 sec*proc (37 tests)
behavior backend          =   0.05 sec*proc (1 test)
main                      =  13.64 sec*proc (3 tests)
main behavior backend     = 2179.29 sec*proc (6 tests)
model behavior            =   0.51 sec*proc (4 tests)
model behavior backend    =   0.11 sec*proc (1 test)

Total Test time (real) = 1515.59 sec

The following tests FAILED:
	 33 - test-llama-context (Timeout)                      main behavior backend
Errors while running CTest</pre>
