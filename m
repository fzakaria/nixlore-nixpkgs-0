From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whisper-cpp: 1.9.2 -> 1.9.5
Date: Thu, 08 Oct 2026 07:19:10 +0000
Message-ID: <571274.c6054750889@nixpkgs.nixlore.dev>
In-Reply-To: <571274@nixpkgs.nixlore.dev>
References: <571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571274#issuecomment-6054750889
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 571274`
Commit: `c75ae60efc3cc8c6e0df7f3384851c7b9fefd68e`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- manim

  ✅ 50 packages built:

- audiobookshelf
- printrun
- escrotum
- auto-editor
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_8-full
- llama-cpp
- ffcast
- llama-cpp-cuda
- python313Packages.pyglet
- llama-cpp-vulkan
- displaycal
- python314Packages.pyglet
- python313Packages.gdsfactory
- python314Packages.pytmx
- python313Packages.manim
- restream
- python313Packages.manimgl
- szurubooru.server
- rofi-screenshot
- python314Packages.pyrender
- tdarr
- tdarr-node
- whisper-cpp-vulkan
- wlr-layout-ui
- tdarr-server
- tone
- ramalama
- python314Packages.moderngl-window
- giph
- midivisualizer
- handbrake
- python313Packages.pyrender
- python313Packages.pytmx
- llama-cpp-rocm
- oven-media-engine
- git-sim
- python314Packages.manimgl
- imagination
- ollaya
- peek
- hyprwhspr-rs
- python314Packages.vmas
- python314Packages.manim
- python313Packages.vmas
- python313Packages.moderngl-window
- liquidsoap
- kdePackages.kdenlive
- manim-slides
- whisper-cpp

---
### `aarch64-linux`

  ✅ 50 packages built:

- llama-cpp
- llama-cpp-vulkan
- llama-cpp-cuda
- audiobookshelf
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.pytmx
- midivisualizer
- displaycal
- python314Packages.manim
- python314Packages.pyglet
- python313Packages.vmas
- python314Packages.pytmx
- python314Packages.pyrender
- ramalama
- restream
- python314Packages.manimgl
- manim
- rofi-screenshot
- hyprwhspr-rs
- python314Packages.vmas
- tdarr-node
- whisper-cpp
- whisper-cpp-vulkan
- tdarr
- wlr-layout-ui
- szurubooru.server
- tone
- tdarr-server
- handbrake
- kdePackages.kdenlive
- giph
- python313Packages.moderngl-window
- ffmpeg_8-full
- auto-editor
- peek
- git-sim
- manim-slides
- ffmpeg-full (ffmpeg_9-full)
- python314Packages.moderngl-window
- printrun
- liquidsoap
- oven-media-engine
- escrotum
- imagination
- ffcast
- python313Packages.gdsfactory
- python313Packages.manim
- ollaya
- python313Packages.manimgl

---
### `aarch64-darwin`

  ❌ 26 packages failed to build:

- whisper-cpp
- llama-cpp
- python314Packages.pytmx
- llama-cpp-vulkan
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_8-full
- python313Packages.moderngl-window
- python314Packages.pyglet
- python313Packages.manim
- python313Packages.pyglet
- printrun
- python314Packages.manim
- python314Packages.moderngl-window
- restream
- whisper-cpp-vulkan
- ramalama
- python313Packages.gdsfactory
- manim-slides
- python314Packages.manimgl
- auto-editor
- manim
- python313Packages.manimgl
- git-sim
- tone
- python313Packages.pytmx
- szurubooru.server

---

manim
<pre>0.01s setup    tests/test_scene_rendering/test_cli_flags.py::test_input_file_via_cfg
0.01s call     tests/module/mobject/graphing/test_coordinate_system.py::test_coords_to_point_vectorized
0.01s setup    tests/test_graphical_units/test_animation.py::test_animation_set_default
0.01s setup    tests/opengl/test_override_animation_opengl.py::test_opengl_mobject_inheritance
0.01s setup    tests/test_graphical_units/test_threed.py::test_Arrow3D
0.01s setup    tests/module/mobject/mobject/test_get_set.py::test_generic_set
0.01s call     tests/module/mobject/types/vectorized_mobject/test_vectorized_mobject.py::test_curves_as_submobjects_point_from_proportion
0.01s setup    tests/module/mobject/text/test_code_mobject.py::test_code_initialization_from_string
0.01s setup    tests/module/mobject/text/test_code_mobject.py::test_code_baseline_alignment[-2]
0.01s setup    tests/test_graphical_units/test_img_and_svg.py::test_CubicAndLineto
0.01s setup    tests/module/utils/test_color_helpers.py::test_rgb_to_color_normalizes_int_input_to_floats
0.01s setup    tests/test_graphical_units/test_img_and_svg.py::test_ScaleTransform
0.01s call     tests/module/mobject/svg/test_svg_mobject.py::test_closed_path_does_not_have_extra_point
0.01s call     tests/module/mobject/types/vectorized_mobject/test_vectorized_mobject.py::test_vmobject_different_num_points_and_submobjects_become
0.01s setup    tests/opengl/test_numbers_opengl.py::test_font_size

(1843 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/module/mobject/svg/test_svg_mobject.py::test_set_fill_color - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source/test...
= 1 failed, 1008 passed, 2 skipped, 5 xfailed, 1 xpassed, 10 warnings in 103.04s (0:01:43) =</pre>
