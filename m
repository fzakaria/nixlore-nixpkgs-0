From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: add syclSupport; llama-cpp-sycl: init at 0.6.0
Date: Sun, 18 Oct 2026 01:08:21 +0000
Message-ID: <575183.c6244059029@nixpkgs.nixlore.dev>
In-Reply-To: <575183@nixpkgs.nixlore.dev>
References: <575183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575183#issuecomment-6244059029
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575183`
Commit: `1b26ddb6cd1584278b9228950bd4f75af4a4c91d`

---
### `x86_64-linux`

  ❌ 12 packages failed to build:

- handbrake
- manim
- manim-slides
- python313Packages.pytmx
- python314Packages.manim
- tdarr
- tdarr-server
- tdarr-node
- git-sim
- python313Packages.manim
- python314Packages.vmas
- python313Packages.vmas

  ✅ 40 packages built:

- audiobookshelf
- escrotum
- llama-cpp
- kdePackages.kdenlive
- llama-cpp-cuda
- llama-cpp-sycl
- llama-cpp-vulkan
- auto-editor
- llama-cpp-rocm
- midivisualizer
- displaycal
- oven-media-engine
- peek
- ffcast
- printrun
- ollaya
- ffmpeg-full (ffmpeg_9-full)
- giph
- imagination
- liquidsoap
- python313Packages.moderngl-window
- python313Packages.pyglet
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pytmx
- ffmpeg_8-full
- restream
- rofi-screenshot
- python314Packages.pyrender
- ramalama
- whisper-cpp
- whisper-cpp-vulkan
- wlr-layout-ui
- tone
- hyprwhspr-rs
- python313Packages.pyrender
- szurubooru.server
- python313Packages.gdsfactory
- python314Packages.manimgl
- python313Packages.manimgl

---

Error logs: `x86_64-linux`

manim
<pre>0.01s setup    tests/module/mobject/types/vectorized_mobject/test_vectorized_mobject.py::test_vmobject_add
0.01s setup    tests/utils/test_polylabels.py::test_cell[center0-1.0-rings0]
0.01s call     tests/module/mobject/svg/test_svg_mobject.py::test_closed_path_does_not_have_extra_point
0.01s call     tests/module/mobject/types/vectorized_mobject/test_dashed_vmobject.py::test_dashed_arrow_tip_not_duplicated_in_group_opacity
0.01s call     tests/module/animation/test_composition.py::test_laggedstartmap_default_arg_creator_keeps_submobject_whole
0.01s call     tests/opengl/test_brace_opengl.py::test_brace_tip_under_opengl[subdivided]
0.01s setup    tests/test_graphical_units/test_threed.py::test_AmbientCameraMove
0.01s call     tests/module/test_manager.py::test_manager_render_finalizes_after_early_scene_end
0.01s call     tests/test_graphical_units/test_img_and_svg.py::test_ImageMobject_rotation
0.01s call     tests/module/mobject/types/vectorized_mobject/test_dashed_vmobject.py::test_dashed_arrow_has_single_tip
0.01s setup    tests/test_graphical_units/test_axes.py::test_plot_line_graph
0.01s call     tests/test_scene_rendering/test_parallel_encoding.py::test_encode_job_forwards_frame_repeat
0.01s call     tests/module/test_output_path_behavior.py::test_diagnostic_concat_manifest_records_the_full_scene_only
0.01s call     tests/test_graphical_units/test_img_and_svg.py::test_ImageMobject_points_length
0.01s setup    tests/test_logging/test_logging.py::test_tex_error_logs

(1856 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/interface/test_commands.py::test_manim_init_subcommand - AssertionError: assert &#x27;Manim Commun...developers.\n&#x27; == &#x27;Manim Commun...de...
= 1 failed, 1417 passed, 2 skipped, 5 xfailed, 1 xpassed, 9 warnings in 34.99s =</pre>

python314Packages.manim
<pre>0.01s call     tests/module/mobject/svg/test_svg_mobject.py::test_set_fill_color
0.01s call     tests/module/mobject/graphing/test_number_line.py::test_scaled_coordinate_round_trip[True-log-10]
0.01s call     tests/test_graphical_units/test_img_and_svg.py::test_ImageMobject_points_length
0.01s call     tests/module/utils/test_deprecation.py::test_deprecate_class_msg
0.01s call     tests/module/utils/test_deprecation.py::test_deprecate_class_until
0.01s call     tests/test_scene_rendering/test_parallel_encoding.py::test_encode_failure_precedes_abort_failure
0.01s setup    tests/test_scene_rendering/test_cli_flags.py::test_custom_output_name_gif
0.01s call     tests/module/utils/test_deprecation.py::test_deprecate_class_no_args
0.01s call     tests/interface/test_cache_command.py::test_cache_clear_resolves_each_scene_without_importing_file
0.01s call     tests/test_scene_rendering/test_parallel_encoding.py::test_encode_job_forwards_frame_repeat
0.01s call     tests/module/mobject/graphing/test_number_line.py::test_decimal_config_overrides_defaults
0.01s call     tests/module/mobject/graphing/test_ticks.py::test_elongated_ticks_float_equality
0.01s call     tests/module/animation/test_updaters.py::test_time_based_updater_modifies_mobject
0.01s call     tests/module/mobject/svg/test_svg_mobject.py::test_single_path_turns_into_sequence_of_points
0.01s call     tests/module/mobject/types/vectorized_mobject/test_dashed_vmobject.py::test_dashed_arrow_custom_tip_shape_has_single_tip

(1862 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/interface/test_commands.py::test_manim_init_subcommand - AssertionError: assert &#x27;Manim Commun...developers.\n&#x27; == &#x27;Manim Commun...de...
= 1 failed, 1417 passed, 2 skipped, 5 xfailed, 1 xpassed, 9 warnings in 35.60s =</pre>

python313Packages.manim
<pre>0.01s call     tests/opengl/test_number_line_opengl.py::test_decimal_config_overrides_defaults
0.01s call     tests/opengl/test_animate_opengl.py::test_chaining_overridden_animate
0.01s call     tests/module/test_video_encoder.py::test_transparent_output_requires_alpha_pixel_format
0.01s call     tests/module/mobject/types/vectorized_mobject/test_dashed_vmobject.py::test_dashed_arrow_custom_tip_shape_has_single_tip
0.01s setup    tests/test_logging/test_logging.py::test_tex_error_logs
0.01s call     tests/module/mobject/types/vectorized_mobject/test_dashed_vmobject.py::test_dashed_arrow_tip_not_duplicated_in_group_opacity
0.01s call     tests/module/mobject/test_graph.py::test_tree_layout
0.01s setup    tests/test_graphical_units/test_probability.py::test_negative_values
0.01s call     tests/module/mobject/geometry/test_unit_geometry.py::test_round_corners_collinear_points_stays_finite
0.01s call     tests/module/mobject/mobject/test_family.py::test_shift_family
0.01s call     tests/module/animation/test_composition.py::test_succession_timing
0.01s call     tests/opengl/test_composition_opengl.py::test_succession_in_succession_timing
0.01s call     tests/module/mobject/test_graph.py::test_custom_graph_layout_dict
0.01s call     tests/module/mobject/graphing/test_number_line.py::test_decimal_config_overrides_defaults
0.01s call     tests/opengl/test_numbers_opengl.py::test_font_size

(1860 durations &lt; 0.005s hidden.  Use -vv to show these durations.)
=========================== short test summary info ============================
FAILED tests/interface/test_commands.py::test_manim_init_subcommand - AssertionError: assert &#x27;Manim Commun...developers.\n&#x27; == &#x27;Manim Commun...de...
= 1 failed, 1417 passed, 2 skipped, 5 xfailed, 1 xpassed, 9 warnings in 36.82s =</pre>
