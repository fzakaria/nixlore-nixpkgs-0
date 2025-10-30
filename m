From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyglet: 2.0.10 -> 2.1.9
Date: Thu, 30 Oct 2025 06:31:21 +0000
Message-ID: <456919.c3466309656@nixpkgs.nixlore.dev>
In-Reply-To: <456919@nixpkgs.nixlore.dev>
References: <456919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456919#issuecomment-3466309656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456919`
Commit: `506f06214cd20e79eba0fb5259a08c1cce35242e`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- git-sim
- git-sim.dist
- manim (python313Packages.manim)
- manim-slides
- manim-slides.dist
- manim.dist (python313Packages.manim.dist)
- python312Packages.manim
- python312Packages.manim.dist

  :white_check_mark: 28 packages built:

- printrun
- printrun.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- wlr-layout-ui
- wlr-layout-ui.dist

---

Error logs: `x86_64-linux`

manim
<pre>0.01s call     tests/module/utils/test_hashing.py::test_JSON_with_method
0.01s call     tests/opengl/test_opengl_vectorized_mobject.py::test_vdict_init
0.01s setup    tests/module/mobject/text/test_numbers.py::test_set_value_size
0.01s call     tests/opengl/test_svg_mobject_opengl.py::test_stroke_overrides_color
0.01s setup    tests/module/utils/test_space_ops.py::test_shoelace
0.01s setup    tests/module/mobject/graphing/test_ticks.py::test_expected_ticks_generated
0.01s setup    tests/test_graphical_units/test_updaters.py::test_UpdateSceneDuringAnimation
0.01s setup    tests/test_graphical_units/test_indication.py::test_Flash
0.01s setup    tests/test_graphical_units/test_transform.py::test_MoveToTarget
0.01s setup    tests/test_scene_rendering/test_sections.py::test_skip_animations
0.01s setup    tests/module/mobject/geometry/test_unit_geometry.py::test_Square_side_length_consistent_after_scale_and_rotation
0.01s setup    tests/module/scene/test_threed_scene.py::test_fixed_mobjects
0.01s setup    tests/test_graphical_units/test_geometry.py::test_Elbow
0.01s setup    tests/interface/test_commands.py::test_manim_checkhealth_failing_subcommand
0.01s setup    tests/opengl/test_numbers_opengl.py::test_font_size

(1213 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/interface/test_commands.py::test_manim_cfg_subcommand - AssertionError: assert &#x27;Manim Commun...developers.\n&#x27; == &#x27;Manim Community v...
= 1 failed, 685 passed, 1 skipped, 5 xfailed, 1 xpassed, 184 warnings in 84.49s (0:01:24) =</pre>

python312Packages.manim
<pre>0.01s call     tests/opengl/test_opengl_vectorized_mobject.py::test_opengl_vmobject_add
0.01s setup    tests/module/mobject/text/test_texmobject.py::test_log_error_no_relevant_context
0.01s setup    tests/module/mobject/graphing/test_number_line.py::test_point_to_number
0.01s setup    tests/module/mobject/types/vectorized_mobject/test_vectorized_mobject.py::test_vmobject_add_points_as_corners
0.01s setup    tests/test_graphical_units/test_geometry.py::test_ArcBetweenPoints
0.01s setup    tests/test_graphical_units/test_axes.py::test_axis_tip_default_width_height
0.01s setup    tests/module/utils/test_manim_color.py::test_init_with_tuple_float
0.01s setup    tests/test_graphical_units/test_axes.py::test_plot_derivative_graph[True]
0.01s setup    tests/test_graphical_units/test_probability.py::test_negative_values
0.01s setup    tests/test_graphical_units/test_threed.py::test_CameraMoveAxes
0.01s setup    tests/module/animation/test_composition.py::test_succession_timing
0.01s setup    tests/module/mobject/text/test_texmobject.py::test_tex_size
0.01s call     tests/opengl/test_override_animation_opengl.py::test_opengl_mobject_inheritance
0.01s teardown tests/module/utils/test_deprecation.py::test_deprecate_class_since
0.01s setup    tests/module/mobject/test_value_tracker.py::test_value_tracker_isub

(1239 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/interface/test_commands.py::test_manim_cfg_subcommand - AssertionError: assert &#x27;Manim Commun...developers.\n&#x27; == &#x27;Manim Community v...
= 1 failed, 685 passed, 1 skipped, 6 xfailed, 193 warnings in 69.16s (0:01:09) =</pre>
