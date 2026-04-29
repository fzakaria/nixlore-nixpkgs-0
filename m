From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita: Cannot use font selection menu (still an issue even with latest git source override)
Date: Wed, 29 Apr 2026 06:38:35 +0000
Message-ID: <514662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514662
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The menu for changing the font family under the text properties docker in the krita workspace does not show any fonts when using the krita nix package, preventing users from changing the font of added text boxes in krita.

This does not happen on the appimage version of krita.

### Steps to reproduce

1. Use NixOS Unstable
2. Install Krita
3. Open up a file in Krita
4. Navigate to text properties docker
5. create a text box
6. attempt to change font of text box using font family option under text properties docker

### Expected behaviour

text properties docker font family menu works normally, allowing user to pick fonts on system.

### Screenshots

https://github.com/user-attachments/assets/983a1aa0-6fb7-4b79-8456-756de26297c0

### Relevant log output
```console
❯ krita
Fontconfig warning: ignoring en_Latn_SG: not a valid region tag
NOT COOL: Duplicated action name from xml data:  "sfxConfig"
NOT COOL: Duplicated action name from xml data:  "object_order_raise"
NOT COOL: Duplicated action name from xml data:  "object_align_horizontal_right"
NOT COOL: Duplicated action name from xml data:  "object_ungroup"
NOT COOL: Duplicated action name from xml data:  "object_order_back"
NOT COOL: Duplicated action name from xml data:  "object_order_front"
NOT COOL: Duplicated action name from xml data:  "object_align_vertical_center"
NOT COOL: Duplicated action name from xml data:  "object_group"
NOT COOL: Duplicated action name from xml data:  "object_align_horizontal_left"
NOT COOL: Duplicated action name from xml data:  "object_align_vertical_top"
NOT COOL: Duplicated action name from xml data:  "object_align_horizontal_center"
NOT COOL: Duplicated action name from xml data:  "object_order_lower"
NOT COOL: Duplicated action name from xml data:  "object_align_vertical_bottom"
NOT COOL: Duplicated action name from xml data:  "object_distribute_horizontal_left"
NOT COOL: Duplicated action name from xml data:  "object_distribute_horizontal_center"
NOT COOL: Duplicated action name from xml data:  "object_distribute_horizontal_right"
NOT COOL: Duplicated action name from xml data:  "object_distribute_horizontal_gaps"
NOT COOL: Duplicated action name from xml data:  "object_distribute_vertical_top"
NOT COOL: Duplicated action name from xml data:  "object_distribute_vertical_center"
NOT COOL: Duplicated action name from xml data:  "object_distribute_vertical_bottom"
NOT COOL: Duplicated action name from xml data:  "object_distribute_vertical_gaps"
NOT COOL: Duplicated action name from xml data:  "object_transform_rotate_90_cw"
NOT COOL: Duplicated action name from xml data:  "object_transform_rotate_90_ccw"
NOT COOL: Duplicated action name from xml data:  "object_transform_rotate_180"
NOT COOL: Duplicated action name from xml data:  "object_transform_mirror_horizontally"
NOT COOL: Duplicated action name from xml data:  "object_transform_mirror_vertically"
NOT COOL: Duplicated action name from xml data:  "object_transform_reset"
NOT COOL: Duplicated action name from xml data:  "object_unite"
NOT COOL: Duplicated action name from xml data:  "object_intersect"
NOT COOL: Duplicated action name from xml data:  "object_subtract"
NOT COOL: Duplicated action name from xml data:  "object_split"
NOT COOL: Duplicated action name from xml data:  "text_type_preformatted"
NOT COOL: Duplicated action name from xml data:  "text_type_inline_wrap"
NOT COOL: Duplicated action name from xml data:  "text_type_pre_positioned"
NOT COOL: Duplicated action name from xml data:  "add_shape_to_flow_area"
NOT COOL: Duplicated action name from xml data:  "subtract_shape_from_flow_area"
NOT COOL: Duplicated action name from xml data:  "put_text_on_path"
NOT COOL: Duplicated action name from xml data:  "remove_shapes_from_text_flow"
NOT COOL: Duplicated action name from xml data:  "flow_shape_type_toggle"
NOT COOL: Duplicated action name from xml data:  "flow_shape_order_back"
NOT COOL: Duplicated action name from xml data:  "flow_shape_order_earlier"
NOT COOL: Duplicated action name from xml data:  "flow_shape_order_later"
NOT COOL: Duplicated action name from xml data:  "flow_shape_order_front"
NOT COOL: Duplicated action name from xml data:  "calligraphy_increase_width"
NOT COOL: Duplicated action name from xml data:  "calligraphy_increase_angle"
NOT COOL: Duplicated action name from xml data:  "calligraphy_decrease_width"
NOT COOL: Duplicated action name from xml data:  "calligraphy_decrease_angle"
NOT COOL: Duplicated action name from xml data:  "KisAssistantTool"
NOT COOL: Duplicated action name from xml data:  "KisToolCrop"
NOT COOL: Duplicated action name from xml data:  "KisToolEncloseAndFill"
NOT COOL: Duplicated action name from xml data:  "KisToolPath"
NOT COOL: Duplicated action name from xml data:  "KisToolPencil"
NOT COOL: Duplicated action name from xml data:  "KisToolPolygon"
NOT COOL: Duplicated action name from xml data:  "KisToolPolyline"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectContiguous"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectElliptical"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectMagnetic"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectOutline"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectPath"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectPolygonal"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectRectangular"
NOT COOL: Duplicated action name from xml data:  "KisToolSelectSimilar"
NOT COOL: Duplicated action name from xml data:  "KisToolTransform"
NOT COOL: Duplicated action name from xml data:  "KisToolTransformFree"
NOT COOL: Duplicated action name from xml data:  "KisToolTransformPerspective"
NOT COOL: Duplicated action name from xml data:  "KisToolTransformWarp"
NOT COOL: Duplicated action name from xml data:  "KisToolTransformCage"
NOT COOL: Duplicated action name from xml data:  "KisToolTransformLiquify"
NOT COOL: Duplicated action name from xml data:  "KisToolTransformMesh"
NOT COOL: Duplicated action name from xml data:  "movetool-move-up"
NOT COOL: Duplicated action name from xml data:  "movetool-move-down"
NOT COOL: Duplicated action name from xml data:  "movetool-show-coordinates"
NOT COOL: Duplicated action name from xml data:  "movetool-move-left"
NOT COOL: Duplicated action name from xml data:  "movetool-move-right"
NOT COOL: Duplicated action name from xml data:  "movetool-move-up-more"
NOT COOL: Duplicated action name from xml data:  "movetool-move-down-more"
NOT COOL: Duplicated action name from xml data:  "movetool-move-left-more"
NOT COOL: Duplicated action name from xml data:  "movetool-move-right-more"
NOT COOL: Duplicated action name from xml data:  "convert-to-path"
NOT COOL: Duplicated action name from xml data:  "pathpoint-remove"
NOT COOL: Duplicated action name from xml data:  "path-break-segment"
NOT COOL: Duplicated action name from xml data:  "pathsegment-line"
NOT COOL: Duplicated action name from xml data:  "path-break-point"
NOT COOL: Duplicated action name from xml data:  "path-break-selection"
NOT COOL: Duplicated action name from xml data:  "pathpoint-line"
NOT COOL: Duplicated action name from xml data:  "pathpoint-symmetric"
NOT COOL: Duplicated action name from xml data:  "pathpoint-curve"
NOT COOL: Duplicated action name from xml data:  "pathsegment-curve"
NOT COOL: Duplicated action name from xml data:  "pathpoint-insert"
NOT COOL: Duplicated action name from xml data:  "pathpoint-corner"
NOT COOL: Duplicated action name from xml data:  "pathpoint-merge"
NOT COOL: Duplicated action name from xml data:  "pathpoint-join"
NOT COOL: Duplicated action name from xml data:  "pathpoint-smooth"
NOT COOL: Duplicated action name from xml data:  "SvgTextTool"
NOT COOL: Duplicated action name from xml data:  "svg_insert_special_character"
NOT COOL: Duplicated action name from xml data:  "svg_align_right"
NOT COOL: Duplicated action name from xml data:  "svg_align_left"
NOT COOL: Duplicated action name from xml data:  "svg_align_justified"
NOT COOL: Duplicated action name from xml data:  "svg_align_center"
NOT COOL: Duplicated action name from xml data:  "svg_decrease_font_size"
NOT COOL: Duplicated action name from xml data:  "svg_increase_font_size"
NOT COOL: Duplicated action name from xml data:  "svg_format_subscript"
NOT COOL: Duplicated action name from xml data:  "svg_format_superscript"
NOT COOL: Duplicated action name from xml data:  "svg_format_underline"
NOT COOL: Duplicated action name from xml data:  "svg_format_strike_through"
NOT COOL: Duplicated action name from xml data:  "svg_weight_bold"
NOT COOL: Duplicated action name from xml data:  "svg_format_italic"
NOT COOL: Duplicated action name from xml data:  "svg_weight_normal"
NOT COOL: Duplicated action name from xml data:  "svg_weight_demi"
NOT COOL: Duplicated action name from xml data:  "svg_weight_black"
NOT COOL: Duplicated action name from xml data:  "svg_weight_light"
NOT COOL: Duplicated action name from xml data:  "svg_settings"
NOT COOL: Duplicated action name from xml data:  "svg_font_kerning"
NOT COOL: Duplicated action name from xml data:  "svg_paste_rich_text"
NOT COOL: Duplicated action name from xml data:  "svg_paste_plain_text"
NOT COOL: Duplicated action name from xml data:  "svg_type_setting_move_selection_start_down_1_px"
NOT COOL: Duplicated action name from xml data:  "svg_type_setting_move_selection_start_up_1_px"
NOT COOL: Duplicated action name from xml data:  "svg_type_setting_move_selection_start_left_1_px"
NOT COOL: Duplicated action name from xml data:  "svg_type_setting_move_selection_start_right_1_px"
NOT COOL: Duplicated action name from xml data:  "svg_remove_transforms_from_range"
NOT COOL: Duplicated action name from xml data:  "svg_clear_formatting"
NOT COOL: Duplicated action name from xml data:  "show_wg_color_selector"
NOT COOL: Duplicated action name from xml data:  "show_wg_shade_selector"
NOT COOL: Duplicated action name from xml data:  "show_wg_mypaint_selector"
NOT COOL: Duplicated action name from xml data:  "show_wg_color_history"
NOT COOL: Duplicated action name from xml data:  "wgcs_lighten_color"
NOT COOL: Duplicated action name from xml data:  "wgcs_darken_color"
NOT COOL: Duplicated action name from xml data:  "wgcs_increase_saturation"
NOT COOL: Duplicated action name from xml data:  "wgcs_decrease_saturation"
NOT COOL: Duplicated action name from xml data:  "wgcs_shift_hue_clockwise"
NOT COOL: Duplicated action name from xml data:  "wgcs_shift_hue_counterclockwise"
NOT COOL: Duplicated action name from xml data:  "krita_filter_asc-cdl"
NOT COOL: Duplicated action name from xml data:  "krita_filter_crosschannel"
NOT COOL: Duplicated action name from xml data:  "krita_filter_height to normal"
NOT COOL: Duplicated action name from xml data:  "dbexplorer"
NOT COOL: Duplicated action name from xml data:  "krita_filter_gaussianhighpass"
NOT COOL: Duplicated action name from xml data:  "krita_filter_gradientmap"
NOT COOL: Duplicated action name from xml data:  "krita_filter_halftone"
NOT COOL: Duplicated action name from xml data:  "open_resources_directory"
NOT COOL: Duplicated action name from xml data:  "windows_cascade"
NOT COOL: Duplicated action name from xml data:  "windows_tile"
NOT COOL: Duplicated action name from xml data:  "create_bundle"
NOT COOL: Duplicated action name from xml data:  "mainToolBar"
NOT COOL: Duplicated action name from xml data:  "lock_toolbars"
NOT COOL: Duplicated action name from xml data:  "show_color_selector"
NOT COOL: Duplicated action name from xml data:  "show_mypaint_shade_selector"
NOT COOL: Duplicated action name from xml data:  "show_minimal_shade_selector"
NOT COOL: Duplicated action name from xml data:  "show_color_history"
NOT COOL: Duplicated action name from xml data:  "show_common_colors"
NOT COOL: Duplicated action name from xml data:  "show_tool_options"
NOT COOL: Duplicated action name from xml data:  "show_brush_editor"
NOT COOL: Duplicated action name from xml data:  "show_brush_presets"
NOT COOL: Duplicated action name from xml data:  "tablet_debugger"
NOT COOL: Duplicated action name from xml data:  "buginfo"
NOT COOL: Duplicated action name from xml data:  "sysinfo"
NOT COOL: Duplicated action name from xml data:  "color_management_report"
NOT COOL: Duplicated action name from xml data:  "logcatdump"
NOT COOL: Duplicated action name from xml data:  "crashlog"
NOT COOL: Duplicated action name from xml data:  "command_bar_open"
NOT COOL: Duplicated action name from xml data:  "rename_composition"
NOT COOL: Duplicated action name from xml data:  "update_composition"
NOT COOL: Duplicated action name from xml data:  "ruler_pixel_multiple2"
NOT COOL: Duplicated action name from xml data:  "invert_selection"
NOT COOL: Duplicated action name from xml data:  "create_snapshot"
NOT COOL: Duplicated action name from xml data:  "switchto_snapshot"
NOT COOL: Duplicated action name from xml data:  "remove_snapshot"
NOT COOL: Duplicated action name from xml data:  "sample_screen_color"
NOT COOL: Duplicated action name from xml data:  "sample_screen_color_real_canvas"
NOT COOL: Duplicated action name from xml data:  "docker_box"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_lighter"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_darker"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_saturated"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_desaturated"
NOT COOL: Duplicated action name from xml data:  "shift_brush_color_clockwise"
NOT COOL: Duplicated action name from xml data:  "shift_brush_color_counter_clockwise"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_redder"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_greener"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_bluer"
NOT COOL: Duplicated action name from xml data:  "make_brush_color_yellower"
NOT COOL: Duplicated action name from xml data:  "increase_opacity"
NOT COOL: Duplicated action name from xml data:  "decrease_opacity"
NOT COOL: Duplicated action name from xml data:  "increase_flow"
NOT COOL: Duplicated action name from xml data:  "decrease_flow"
NOT COOL: Duplicated action name from xml data:  "increase_fade"
NOT COOL: Duplicated action name from xml data:  "decrease_fade"
NOT COOL: Duplicated action name from xml data:  "increase_scatter"
NOT COOL: Duplicated action name from xml data:  "decrease_scatter"
NOT COOL: Duplicated action name from xml data:  "erase_action"
NOT COOL: Duplicated action name from xml data:  "eraser_preset_action"
NOT COOL: Duplicated action name from xml data:  "eraser_select_preset_action"
NOT COOL: Duplicated action name from xml data:  "brush_select_preset_action"
NOT COOL: Duplicated action name from xml data:  "reload_preset_action"
NOT COOL: Duplicated action name from xml data:  "preserve_alpha"
NOT COOL: Duplicated action name from xml data:  "disable_pressure"
NOT COOL: Duplicated action name from xml data:  "hmirror_action"
NOT COOL: Duplicated action name from xml data:  "vmirror_action"
NOT COOL: Duplicated action name from xml data:  "mirrorX-hideDecorations"
NOT COOL: Duplicated action name from xml data:  "mirrorY-hideDecorations"
NOT COOL: Duplicated action name from xml data:  "mirrorX-lock"
NOT COOL: Duplicated action name from xml data:  "mirrorY-lock"
NOT COOL: Duplicated action name from xml data:  "mirrorX-moveToCenter"
NOT COOL: Duplicated action name from xml data:  "mirrorY-moveToCenter"
NOT COOL: Duplicated action name from xml data:  "toggle-selection-overlay-mode"
NOT COOL: Duplicated action name from xml data:  "next_favorite_preset"
NOT COOL: Duplicated action name from xml data:  "previous_favorite_preset"
NOT COOL: Duplicated action name from xml data:  "previous_preset"
NOT COOL: Duplicated action name from xml data:  "BrushesAndStuff"
NOT COOL: Duplicated action name from xml data:  "reset_fg_bg"
NOT COOL: Duplicated action name from xml data:  "toggle_fg_bg"
NOT COOL: Duplicated action name from xml data:  "toggle_brush_outline"
NOT COOL: Duplicated action name from xml data:  "selection_tool_mode_add"
NOT COOL: Duplicated action name from xml data:  "selection_tool_mode_subtract"
NOT COOL: Duplicated action name from xml data:  "selection_tool_mode_intersect"
NOT COOL: Duplicated action name from xml data:  "selection_tool_mode_replace"
NOT COOL: Duplicated action name from xml data:  "set_weighted_brush_smoothing"
NOT COOL: Duplicated action name from xml data:  "set_no_brush_smoothing"
NOT COOL: Duplicated action name from xml data:  "set_pixel_perfect_smoothing"
NOT COOL: Duplicated action name from xml data:  "set_stabilizer_brush_smoothing"
NOT COOL: Duplicated action name from xml data:  "decrease_brush_size"
NOT COOL: Duplicated action name from xml data:  "set_simple_brush_smoothing"
NOT COOL: Duplicated action name from xml data:  "increase_brush_size"
NOT COOL: Duplicated action name from xml data:  "rotate_brush_tip_clockwise"
NOT COOL: Duplicated action name from xml data:  "rotate_brush_tip_clockwise_precise"
NOT COOL: Duplicated action name from xml data:  "rotate_brush_tip_counter_clockwise"
NOT COOL: Duplicated action name from xml data:  "rotate_brush_tip_counter_clockwise_precise"
NOT COOL: Duplicated action name from xml data:  "toggle_assistant"
NOT COOL: Duplicated action name from xml data:  "undo_polygon_selection"
NOT COOL: Duplicated action name from xml data:  "fill_selection_foreground_color_opacity"
NOT COOL: Duplicated action name from xml data:  "fill_selection_background_color_opacity"
NOT COOL: Duplicated action name from xml data:  "fill_selection_pattern_opacity"
NOT COOL: Duplicated action name from xml data:  "convert_selection_to_shape"
NOT COOL: Duplicated action name from xml data:  "show-global-selection-mask"
NOT COOL: Duplicated action name from xml data:  "krita_filter_colortoalpha"
NOT COOL: Duplicated action name from xml data:  "krita_filter_top edge detections"
NOT COOL: Duplicated action name from xml data:  "krita_filter_indexcolors"
NOT COOL: Duplicated action name from xml data:  "krita_filter_emboss horizontal only"
NOT COOL: Duplicated action name from xml data:  "krita_filter_dodge"
NOT COOL: Duplicated action name from xml data:  "krita_filter_sharpen"
NOT COOL: Duplicated action name from xml data:  "krita_filter_burn"
NOT COOL: Duplicated action name from xml data:  "krita_filter_mean removal"
NOT COOL: Duplicated action name from xml data:  "krita_filter_gaussian blur"
NOT COOL: Duplicated action name from xml data:  "krita_filter_emboss all directions"
NOT COOL: Duplicated action name from xml data:  "krita_filter_smalltiles"
NOT COOL: Duplicated action name from xml data:  "krita_filter_levels"
NOT COOL: Duplicated action name from xml data:  "krita_filter_sobel"
NOT COOL: Duplicated action name from xml data:  "krita_filter_wave"
NOT COOL: Duplicated action name from xml data:  "krita_filter_motion blur"
NOT COOL: Duplicated action name from xml data:  "krita_filter_invert"
NOT COOL: Duplicated action name from xml data:  "krita_filter_perchannel"
NOT COOL: Duplicated action name from xml data:  "krita_filter_pixelize"
NOT COOL: Duplicated action name from xml data:  "krita_filter_emboss laplascian"
NOT COOL: Duplicated action name from xml data:  "krita_filter_left edge detections"
NOT COOL: Duplicated action name from xml data:  "krita_filter_blur"
NOT COOL: Duplicated action name from xml data:  "krita_filter_raindrops"
NOT COOL: Duplicated action name from xml data:  "krita_filter_bottom edge detections"
NOT COOL: Duplicated action name from xml data:  "krita_filter_noise"
NOT COOL: Duplicated action name from xml data:  "krita_filter_colorbalance"
NOT COOL: Duplicated action name from xml data:  "krita_filter_phongbumpmap"
NOT COOL: Duplicated action name from xml data:  "krita_filter_desaturate"
NOT COOL: Duplicated action name from xml data:  "krita_filter_colortransfer"
NOT COOL: Duplicated action name from xml data:  "krita_filter_emboss vertical only"
NOT COOL: Duplicated action name from xml data:  "krita_filter_lens blur"
NOT COOL: Duplicated action name from xml data:  "krita_filter_minimize"
NOT COOL: Duplicated action name from xml data:  "krita_filter_maximize"
NOT COOL: Duplicated action name from xml data:  "krita_filter_oilpaint"
NOT COOL: Duplicated action name from xml data:  "krita_filter_right edge detections"
NOT COOL: Duplicated action name from xml data:  "krita_filter_autocontrast"
NOT COOL: Duplicated action name from xml data:  "krita_filter_roundcorners"
NOT COOL: Duplicated action name from xml data:  "krita_filter_unsharp"
NOT COOL: Duplicated action name from xml data:  "krita_filter_emboss"
NOT COOL: Duplicated action name from xml data:  "krita_filter_emboss horizontal and vertical"
NOT COOL: Duplicated action name from xml data:  "krita_filter_randompick"
NOT COOL: Duplicated action name from xml data:  "krita_filter_gaussiannoisereducer"
NOT COOL: Duplicated action name from xml data:  "krita_filter_posterize"
NOT COOL: Duplicated action name from xml data:  "krita_filter_waveletnoisereducer"
NOT COOL: Duplicated action name from xml data:  "krita_filter_hsvadjustment"
NOT COOL: Duplicated action name from xml data:  "Next Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Previous Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Normal Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Dissolve Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Behind Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Clear Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Darken Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Multiply Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Color Burn Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Linear Burn Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Lighten Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Screen Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Color Dodge Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Linear Dodge Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Overlay Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Hard Overlay Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Soft Light Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Hard Light Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Vivid Light Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Linear Light Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Pin Light Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Hard Mix Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Difference Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Exclusion Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Hue Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Saturation Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Color Blending Mode"
NOT COOL: Duplicated action name from xml data:  "Select Luminosity Blending Mode"
NOT COOL: Duplicated action name from xml data:  "previous_frame"
NOT COOL: Duplicated action name from xml data:  "next_frame"
NOT COOL: Duplicated action name from xml data:  "previous_keyframe"
NOT COOL: Duplicated action name from xml data:  "next_keyframe"
NOT COOL: Duplicated action name from xml data:  "previous_matching_keyframe"
NOT COOL: Duplicated action name from xml data:  "next_matching_keyframe"
NOT COOL: Duplicated action name from xml data:  "previous_unfiltered_keyframe"
NOT COOL: Duplicated action name from xml data:  "next_unfiltered_keyframe"
NOT COOL: Duplicated action name from xml data:  "toggle_playback"
NOT COOL: Duplicated action name from xml data:  "stop_playback"
NOT COOL: Duplicated action name from xml data:  "add_blank_frame"
NOT COOL: Duplicated action name from xml data:  "add_duplicate_frame"
NOT COOL: Duplicated action name from xml data:  "toggle_onion_skin"
NOT COOL: Duplicated action name from xml data:  "first_frame"
NOT COOL: Duplicated action name from xml data:  "last_frame"
NOT COOL: Duplicated action name from xml data:  "auto_key"
NOT COOL: Duplicated action name from xml data:  "drop_frames"
NOT COOL: Duplicated action name from xml data:  "pin_to_timeline"
NOT COOL: Duplicated action name from xml data:  "insert_keyframe_left"
NOT COOL: Duplicated action name from xml data:  "insert_keyframe_right"
NOT COOL: Duplicated action name from xml data:  "insert_multiple_keyframes"
NOT COOL: Duplicated action name from xml data:  "remove_frames_and_pull"
NOT COOL: Duplicated action name from xml data:  "remove_frames"
NOT COOL: Duplicated action name from xml data:  "insert_column_left"
NOT COOL: Duplicated action name from xml data:  "insert_column_right"
NOT COOL: Duplicated action name from xml data:  "insert_multiple_columns"
NOT COOL: Duplicated action name from xml data:  "remove_columns_and_pull"
NOT COOL: Duplicated action name from xml data:  "remove_columns"
NOT COOL: Duplicated action name from xml data:  "insert_hold_frame"
NOT COOL: Duplicated action name from xml data:  "insert_multiple_hold_frames"
NOT COOL: Duplicated action name from xml data:  "remove_hold_frame"
NOT COOL: Duplicated action name from xml data:  "remove_multiple_hold_frames"
NOT COOL: Duplicated action name from xml data:  "insert_hold_column"
NOT COOL: Duplicated action name from xml data:  "insert_multiple_hold_columns"
NOT COOL: Duplicated action name from xml data:  "remove_hold_column"
NOT COOL: Duplicated action name from xml data:  "remove_multiple_hold_columns"
NOT COOL: Duplicated action name from xml data:  "add_scalar_keyframes"
NOT COOL: Duplicated action name from xml data:  "remove_scalar_keyframe"
NOT COOL: Duplicated action name from xml data:  "mirror_frames"
NOT COOL: Duplicated action name from xml data:  "mirror_columns"
NOT COOL: Duplicated action name from xml data:  "clear_animation_cache"
NOT COOL: Duplicated action name from xml data:  "copy_frames"
NOT COOL: Duplicated action name from xml data:  "copy_frames_as_clones"
NOT COOL: Duplicated action name from xml data:  "make_clones_unique"
NOT COOL: Duplicated action name from xml data:  "cut_frames"
NOT COOL: Duplicated action name from xml data:  "paste_frames"
NOT COOL: Duplicated action name from xml data:  "copy_columns_to_clipboard"
NOT COOL: Duplicated action name from xml data:  "cut_columns_to_clipboard"
NOT COOL: Duplicated action name from xml data:  "paste_columns_from_clipboard"
NOT COOL: Duplicated action name from xml data:  "set_start_time"
NOT COOL: Duplicated action name from xml data:  "set_end_time"
NOT COOL: Duplicated action name from xml data:  "update_playback_range"
NOT COOL: Duplicated action name from xml data:  "activateNextLayer"
NOT COOL: Duplicated action name from xml data:  "activateNextSiblingLayer"
NOT COOL: Duplicated action name from xml data:  "activatePreviousLayer"
NOT COOL: Duplicated action name from xml data:  "activatePreviousSiblingLayer"
NOT COOL: Duplicated action name from xml data:  "switchToPreviouslyActiveNode"
NOT COOL: Duplicated action name from xml data:  "add_new_group_layer"
NOT COOL: Duplicated action name from xml data:  "add_new_clone_layer"
NOT COOL: Duplicated action name from xml data:  "add_new_shape_layer"
NOT COOL: Duplicated action name from xml data:  "add_new_adjustment_layer"
NOT COOL: Duplicated action name from xml data:  "add_new_fill_layer"
NOT COOL: Duplicated action name from xml data:  "add_new_file_layer"
NOT COOL: Duplicated action name from xml data:  "add_new_transparency_mask"
NOT COOL: Duplicated action name from xml data:  "add_new_filter_mask"
NOT COOL: Duplicated action name from xml data:  "add_new_fast_color_overlay_mask"
NOT COOL: Duplicated action name from xml data:  "add_new_colorize_mask"
NOT COOL: Duplicated action name from xml data:  "add_new_transform_mask"
NOT COOL: Duplicated action name from xml data:  "add_new_selection_mask"
NOT COOL: Duplicated action name from xml data:  "isolate_active_layer"
NOT COOL: Duplicated action name from xml data:  "isolate_active_group"
NOT COOL: Duplicated action name from xml data:  "toggle_layer_lock"
NOT COOL: Duplicated action name from xml data:  "toggle_layer_visibility"
NOT COOL: Duplicated action name from xml data:  "toggle_layer_soloing"
NOT COOL: Duplicated action name from xml data:  "toggle_layer_alpha_lock"
NOT COOL: Duplicated action name from xml data:  "toggle_layer_inherit_alpha"
NOT COOL: Duplicated action name from xml data:  "add_new_paint_layer"
NOT COOL: Duplicated action name from xml data:  "new_from_visible"
NOT COOL: Duplicated action name from xml data:  "duplicatelayer"
NOT COOL: Duplicated action name from xml data:  "cut_selection_to_new_layer"
NOT COOL: Duplicated action name from xml data:  "copy_selection_to_new_layer"
NOT COOL: Duplicated action name from xml data:  "copy_layer_clipboard"
NOT COOL: Duplicated action name from xml data:  "cut_layer_clipboard"
NOT COOL: Duplicated action name from xml data:  "paste_layer_from_clipboard"
NOT COOL: Duplicated action name from xml data:  "create_quick_group"
NOT COOL: Duplicated action name from xml data:  "quick_ungroup"
NOT COOL: Duplicated action name from xml data:  "create_quick_clipping_group"
NOT COOL: Duplicated action name from xml data:  "select_all_layers"
NOT COOL: Duplicated action name from xml data:  "select_visible_layers"
NOT COOL: Duplicated action name from xml data:  "select_locked_layers"
NOT COOL: Duplicated action name from xml data:  "select_invisible_layers"
NOT COOL: Duplicated action name from xml data:  "select_unlocked_layers"
NOT COOL: Duplicated action name from xml data:  "save_node_as_image"
NOT COOL: Duplicated action name from xml data:  "save_vector_node_to_svg"
NOT COOL: Duplicated action name from xml data:  "save_groups_as_images"
NOT COOL: Duplicated action name from xml data:  "convert_group_to_animated"
NOT COOL: Duplicated action name from xml data:  "convert_to_animated"
NOT COOL: Duplicated action name from xml data:  "convert_to_file_layer"
NOT COOL: Duplicated action name from xml data:  "import_layer_from_file"
NOT COOL: Duplicated action name from xml data:  "import_layer_as_paint_layer"
NOT COOL: Duplicated action name from xml data:  "import_layer_as_transparency_mask"
NOT COOL: Duplicated action name from xml data:  "import_layer_as_filter_mask"
NOT COOL: Duplicated action name from xml data:  "import_layer_as_selection_mask"
NOT COOL: Duplicated action name from xml data:  "convert_to_paint_layer"
NOT COOL: Duplicated action name from xml data:  "convert_to_transparency_mask"
NOT COOL: Duplicated action name from xml data:  "convert_to_filter_mask"
NOT COOL: Duplicated action name from xml data:  "convert_to_selection_mask"
NOT COOL: Duplicated action name from xml data:  "split_alpha_into_mask"
NOT COOL: Duplicated action name from xml data:  "split_alpha_write"
NOT COOL: Duplicated action name from xml data:  "split_alpha_save_merged"
NOT COOL: Duplicated action name from xml data:  "layersplit"
NOT COOL: Duplicated action name from xml data:  "waveletdecompose"
NOT COOL: Duplicated action name from xml data:  "mirrorNodeX"
NOT COOL: Duplicated action name from xml data:  "mirrorNodeY"
NOT COOL: Duplicated action name from xml data:  "rotatelayer"
NOT COOL: Duplicated action name from xml data:  "rotateLayerCW90"
NOT COOL: Duplicated action name from xml data:  "rotateLayerCCW90"
NOT COOL: Duplicated action name from xml data:  "rotateLayer180"
NOT COOL: Duplicated action name from xml data:  "layersize"
NOT COOL: Duplicated action name from xml data:  "shearlayer"
NOT COOL: Duplicated action name from xml data:  "mirrorAllNodesX"
NOT COOL: Duplicated action name from xml data:  "mirrorAllNodesY"
NOT COOL: Duplicated action name from xml data:  "rotateAllLayers"
NOT COOL: Duplicated action name from xml data:  "rotateAllLayersCW90"
NOT COOL: Duplicated action name from xml data:  "rotateAllLayersCCW90"
NOT COOL: Duplicated action name from xml data:  "rotateAllLayers180"
NOT COOL: Duplicated action name from xml data:  "scaleAllLayers"
NOT COOL: Duplicated action name from xml data:  "shearAllLayers"
NOT COOL: Duplicated action name from xml data:  "offsetlayer"
NOT COOL: Duplicated action name from xml data:  "clones_array"
NOT COOL: Duplicated action name from xml data:  "EditLayerMetaData"
NOT COOL: Duplicated action name from xml data:  "histogram"
NOT COOL: Duplicated action name from xml data:  "layercolorspaceconversion"
NOT COOL: Duplicated action name from xml data:  "unifylayerscolorspace"
NOT COOL: Duplicated action name from xml data:  "merge_layer"
NOT COOL: Duplicated action name from xml data:  "flatten_layer"
NOT COOL: Duplicated action name from xml data:  "flatten_image"
NOT COOL: Duplicated action name from xml data:  "layer_style"
NOT COOL: Duplicated action name from xml data:  "LayerGroupSwitcher/previous"
NOT COOL: Duplicated action name from xml data:  "LayerGroupSwitcher/next"
NOT COOL: Duplicated action name from xml data:  "RenameCurrentLayer"
NOT COOL: Duplicated action name from xml data:  "remove_layer"
NOT COOL: Duplicated action name from xml data:  "move_layer_up"
NOT COOL: Duplicated action name from xml data:  "move_layer_down"
NOT COOL: Duplicated action name from xml data:  "layer_properties"
NOT COOL: Duplicated action name from xml data:  "set-copy-from"
NOT COOL: Duplicated action name from xml data:  "create_reference_image_from_active_layer"
NOT COOL: Duplicated action name from xml data:  "create_reference_image_from_visible_canvas"
NOT COOL: Duplicated action name from xml data:  "force_palette_colors"
NOT COOL: Duplicated action name from xml data:  "file_new"
NOT COOL: Duplicated action name from xml data:  "file_open"
NOT COOL: Duplicated action name from xml data:  "file_open_recent"
NOT COOL: Duplicated action name from xml data:  "file_save"
NOT COOL: Duplicated action name from xml data:  "file_save_as"
NOT COOL: Duplicated action name from xml data:  "file_sessions"
NOT COOL: Duplicated action name from xml data:  "file_import_file"
NOT COOL: Duplicated action name from xml data:  "file_export_file"
NOT COOL: Duplicated action name from xml data:  "file_export_advanced"
NOT COOL: Duplicated action name from xml data:  "file_import_animation"
NOT COOL: Duplicated action name from xml data:  "file_import_video_animation"
NOT COOL: Duplicated action name from xml data:  "render_animation"
NOT COOL: Duplicated action name from xml data:  "render_animation_again"
NOT COOL: Duplicated action name from xml data:  "save_incremental_version"
NOT COOL: Duplicated action name from xml data:  "save_incremental_backup"
NOT COOL: Duplicated action name from xml data:  "create_template"
NOT COOL: Duplicated action name from xml data:  "create_copy"
NOT COOL: Duplicated action name from xml data:  "file_documentinfo"
NOT COOL: Duplicated action name from xml data:  "file_close_all"
NOT COOL: Duplicated action name from xml data:  "file_close"
NOT COOL: Duplicated action name from xml data:  "file_quit"
NOT COOL: Duplicated action name from xml data:  "edit_undo"
NOT COOL: Duplicated action name from xml data:  "edit_redo"
NOT COOL: Duplicated action name from xml data:  "edit_cut"
NOT COOL: Duplicated action name from xml data:  "edit_copy"
NOT COOL: Duplicated action name from xml data:  "copy_sharp"
NOT COOL: Duplicated action name from xml data:  "cut_sharp"
NOT COOL: Duplicated action name from xml data:  "copy_merged"
NOT COOL: Duplicated action name from xml data:  "copy_layer_style"
NOT COOL: Duplicated action name from xml data:  "edit_paste"
NOT COOL: Duplicated action name from xml data:  "paste_at"
NOT COOL: Duplicated action name from xml data:  "paste_into"
NOT COOL: Duplicated action name from xml data:  "paste_new"
NOT COOL: Duplicated action name from xml data:  "paste_shape_style"
NOT COOL: Duplicated action name from xml data:  "paste_as_reference"
NOT COOL: Duplicated action name from xml data:  "paste_layer_style"
NOT COOL: Duplicated action name from xml data:  "clear"
NOT COOL: Duplicated action name from xml data:  "fill_selection_foreground_color"
NOT COOL: Duplicated action name from xml data:  "fill_selection_background_color"
NOT COOL: Duplicated action name from xml data:  "fill_selection_pattern"
NOT COOL: Duplicated action name from xml data:  "stroke_shapes"
NOT COOL: Duplicated action name from xml data:  "stroke_selection"
NOT COOL: Duplicated action name from xml data:  "delete_keyframe"
NOT COOL: Duplicated action name from xml data:  "view_newwindow"
NOT COOL: Duplicated action name from xml data:  "windows_next"
NOT COOL: Duplicated action name from xml data:  "windows_previous"
NOT COOL: Duplicated action name from xml data:  "view_show_canvas_only"
NOT COOL: Duplicated action name from xml data:  "fullscreen"
NOT COOL: Duplicated action name from xml data:  "view_detached_canvas"
NOT COOL: Duplicated action name from xml data:  "wrap_around_mode"
NOT COOL: Duplicated action name from xml data:  "wrap_around_hv_axis"
NOT COOL: Duplicated action name from xml data:  "wrap_around_h_axis"
NOT COOL: Duplicated action name from xml data:  "wrap_around_v_axis"
NOT COOL: Duplicated action name from xml data:  "level_of_detail_mode"
NOT COOL: Duplicated action name from xml data:  "softProof"
NOT COOL: Duplicated action name from xml data:  "gamutCheck"
NOT COOL: Duplicated action name from xml data:  "mirror_canvas"
NOT COOL: Duplicated action name from xml data:  "mirror_canvas_around_cursor"
NOT COOL: Duplicated action name from xml data:  "mirror_canvas_around_canvas"
NOT COOL: Duplicated action name from xml data:  "zoom_to_100pct"
NOT COOL: Duplicated action name from xml data:  "view_zoom_in"
NOT COOL: Duplicated action name from xml data:  "view_zoom_out"
NOT COOL: Duplicated action name from xml data:  "zoom_to_fit"
NOT COOL: Duplicated action name from xml data:  "zoom_to_fit_width"
NOT COOL: Duplicated action name from xml data:  "zoom_to_fit_height"
NOT COOL: Duplicated action name from xml data:  "toggle_zoom_to_fit"
NOT COOL: Duplicated action name from xml data:  "rotate_canvas_right"
NOT COOL: Duplicated action name from xml data:  "rotate_canvas_left"
NOT COOL: Duplicated action name from xml data:  "reset_canvas_rotation"
NOT COOL: Duplicated action name from xml data:  "reset_display"
NOT COOL: Duplicated action name from xml data:  "view_print_size"
NOT COOL: Duplicated action name from xml data:  "view_ruler"
NOT COOL: Duplicated action name from xml data:  "rulers_track_mouse"
NOT COOL: Duplicated action name from xml data:  "view_show_guides"
NOT COOL: Duplicated action name from xml data:  "view_lock_guides"
NOT COOL: Duplicated action name from xml data:  "view_snap_to_guides"
NOT COOL: Duplicated action name from xml data:  "showStatusBar"
NOT COOL: Duplicated action name from xml data:  "view_pixel_grid"
NOT COOL: Duplicated action name from xml data:  "view_grid"
NOT COOL: Duplicated action name from xml data:  "view_snap_to_grid"
NOT COOL: Duplicated action name from xml data:  "show_snap_options_popup"
NOT COOL: Duplicated action name from xml data:  "view_snap_orthogonal"
NOT COOL: Duplicated action name from xml data:  "view_snap_node"
NOT COOL: Duplicated action name from xml data:  "view_snap_extension"
NOT COOL: Duplicated action name from xml data:  "view_snap_to_pixel"
NOT COOL: Duplicated action name from xml data:  "view_snap_intersection"
NOT COOL: Duplicated action name from xml data:  "view_snap_bounding_box"
NOT COOL: Duplicated action name from xml data:  "view_snap_image_bounds"
NOT COOL: Duplicated action name from xml data:  "view_snap_image_center"
NOT COOL: Duplicated action name from xml data:  "view_toggle_painting_assistants"
NOT COOL: Duplicated action name from xml data:  "view_toggle_assistant_previews"
NOT COOL: Duplicated action name from xml data:  "view_toggle_reference_images"
NOT COOL: Duplicated action name from xml data:  "image_properties"
NOT COOL: Duplicated action name from xml data:  "image_color"
NOT COOL: Duplicated action name from xml data:  "imagecolorspaceconversion"
NOT COOL: Duplicated action name from xml data:  "trim_to_image"
NOT COOL: Duplicated action name from xml data:  "purge_unused_image_data"
NOT COOL: Duplicated action name from xml data:  "resizeimagetolayer"
NOT COOL: Duplicated action name from xml data:  "resizeimagetoselection"
NOT COOL: Duplicated action name from xml data:  "rotateimage"
NOT COOL: Duplicated action name from xml data:  "rotateImageCW90"
NOT COOL: Duplicated action name from xml data:  "rotateImageCCW90"
NOT COOL: Duplicated action name from xml data:  "rotateImage180"
NOT COOL: Duplicated action name from xml data:  "shearimage"
NOT COOL: Duplicated action name from xml data:  "mirrorImageHorizontal"
NOT COOL: Duplicated action name from xml data:  "mirrorImageVertical"
NOT COOL: Duplicated action name from xml data:  "imagesize"
NOT COOL: Duplicated action name from xml data:  "offsetimage"
NOT COOL: Duplicated action name from xml data:  "canvassize"
NOT COOL: Duplicated action name from xml data:  "imagesplit"
NOT COOL: Duplicated action name from xml data:  "separate"
NOT COOL: Duplicated action name from xml data:  "select_all"
NOT COOL: Duplicated action name from xml data:  "deselect"
NOT COOL: Duplicated action name from xml data:  "reselect"
NOT COOL: Duplicated action name from xml data:  "convert_to_vector_selection"
NOT COOL: Duplicated action name from xml data:  "convert_to_raster_selection"
NOT COOL: Duplicated action name from xml data:  "edit_selection"
NOT COOL: Duplicated action name from xml data:  "convert_shapes_to_vector_selection"
NOT COOL: Duplicated action name from xml data:  "featherselection"
NOT COOL: Duplicated action name from xml data:  "toggle_display_selection"
NOT COOL: Duplicated action name from xml data:  "selectionscale"
NOT COOL: Duplicated action name from xml data:  "colorrange"
NOT COOL: Duplicated action name from xml data:  "selectopaque"
NOT COOL: Duplicated action name from xml data:  "selectopaque_add"
NOT COOL: Duplicated action name from xml data:  "selectopaque_subtract"
NOT COOL: Duplicated action name from xml data:  "selectopaque_intersect"
NOT COOL: Duplicated action name from xml data:  "growselection"
NOT COOL: Duplicated action name from xml data:  "shrinkselection"
NOT COOL: Duplicated action name from xml data:  "borderselection"
NOT COOL: Duplicated action name from xml data:  "smoothselection"
NOT COOL: Duplicated action name from xml data:  "filter_apply_again"
NOT COOL: Duplicated action name from xml data:  "filter_apply_reprompt"
NOT COOL: Duplicated action name from xml data:  "adjust_filters"
NOT COOL: Duplicated action name from xml data:  "artistic_filters"
NOT COOL: Duplicated action name from xml data:  "blur_filters"
NOT COOL: Duplicated action name from xml data:  "color_filters"
NOT COOL: Duplicated action name from xml data:  "edge_filters"
NOT COOL: Duplicated action name from xml data:  "enhance_filters"
NOT COOL: Duplicated action name from xml data:  "emboss_filters"
NOT COOL: Duplicated action name from xml data:  "map_filters"
NOT COOL: Duplicated action name from xml data:  "other_filters"
NOT COOL: Duplicated action name from xml data:  "QMic"
NOT COOL: Duplicated action name from xml data:  "QMicAgain"
NOT COOL: Duplicated action name from xml data:  "options_configure"
NOT COOL: Duplicated action name from xml data:  "manage_bundles"
NOT COOL: Duplicated action name from xml data:  "manage_resources"
NOT COOL: Duplicated action name from xml data:  "switch_application_language"
NOT COOL: Duplicated action name from xml data:  "view_toggledockers"
NOT COOL: Duplicated action name from xml data:  "view_toggledockertitlebars"
NOT COOL: Duplicated action name from xml data:  "options_configure_toolbars"
NOT COOL: Duplicated action name from xml data:  "settings_dockers_menu"
NOT COOL: Duplicated action name from xml data:  "theme_menu"
NOT COOL: Duplicated action name from xml data:  "style_menu"
NOT COOL: Duplicated action name from xml data:  "settings_active_author"
NOT COOL: Duplicated action name from xml data:  "reset_configurations"
NOT COOL: Duplicated action name from xml data:  "options_configure_keybinding"
NOT COOL: Duplicated action name from xml data:  "window"
NOT COOL: Duplicated action name from xml data:  "help_contents"
NOT COOL: Duplicated action name from xml data:  "help_report_bug"
NOT COOL: Duplicated action name from xml data:  "help_about_app"
NOT COOL: Duplicated action name from xml data:  "help_about_kde"
NOT COOL: Duplicated action name from xml data:  "gradients"
NOT COOL: Duplicated action name from xml data:  "patterns"
NOT COOL: Duplicated action name from xml data:  "dual"
NOT COOL: Duplicated action name from xml data:  "chooseForegroundColor"
NOT COOL: Duplicated action name from xml data:  "chooseBackgroundColor"
NOT COOL: Duplicated action name from xml data:  "brushslider1"
NOT COOL: Duplicated action name from xml data:  "brushslider2"
NOT COOL: Duplicated action name from xml data:  "brushslider3"
NOT COOL: Duplicated action name from xml data:  "brushslider4"
NOT COOL: Duplicated action name from xml data:  "brushslider5"
NOT COOL: Duplicated action name from xml data:  "mirror_actions"
NOT COOL: Duplicated action name from xml data:  "select_layout"
NOT COOL: Duplicated action name from xml data:  "workspaces"
NOT COOL: Duplicated action name from xml data:  "mutate"
NOT COOL: Duplicated action name from xml data:  "krita_filter_normalize"
NOT COOL: Duplicated action name from xml data:  "krita_filter_palettize"
NOT COOL: Duplicated action name from xml data:  "plugin_importer_file"
NOT COOL: Duplicated action name from xml data:  "plugin_importer_web"
NOT COOL: Duplicated action name from xml data:  "krita_filter_propagatecolors"
NOT COOL: Duplicated action name from xml data:  "recorder_record_toggle"
NOT COOL: Duplicated action name from xml data:  "recorder_export"
NOT COOL: Duplicated action name from xml data:  "ten_brushes"
NOT COOL: Duplicated action name from xml data:  "activate_preset_1"
NOT COOL: Duplicated action name from xml data:  "activate_preset_2"
NOT COOL: Duplicated action name from xml data:  "activate_preset_3"
NOT COOL: Duplicated action name from xml data:  "activate_preset_4"
NOT COOL: Duplicated action name from xml data:  "activate_preset_5"
NOT COOL: Duplicated action name from xml data:  "activate_preset_6"
NOT COOL: Duplicated action name from xml data:  "activate_preset_7"
NOT COOL: Duplicated action name from xml data:  "activate_preset_8"
NOT COOL: Duplicated action name from xml data:  "activate_preset_9"
NOT COOL: Duplicated action name from xml data:  "activate_preset_0"
NOT COOL: Duplicated action name from xml data:  "execute_script_1"
NOT COOL: Duplicated action name from xml data:  "execute_script_2"
NOT COOL: Duplicated action name from xml data:  "execute_script_3"
NOT COOL: Duplicated action name from xml data:  "execute_script_4"
NOT COOL: Duplicated action name from xml data:  "execute_script_5"
NOT COOL: Duplicated action name from xml data:  "execute_script_6"
NOT COOL: Duplicated action name from xml data:  "execute_script_7"
NOT COOL: Duplicated action name from xml data:  "execute_script_8"
NOT COOL: Duplicated action name from xml data:  "execute_script_9"
NOT COOL: Duplicated action name from xml data:  "execute_script_10"
NOT COOL: Duplicated action name from xml data:  "krita_filter_threshold"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolDyna"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolRectangle"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolMultiBrush"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolLazyBrush"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolSmartPatch"
NOT COOL: Duplicated action name from xml data:  "PanTool"
NOT COOL: Duplicated action name from xml data:  "InteractionTool"
NOT COOL: Duplicated action name from xml data:  "KritaSelected/KisToolColorSampler"
NOT COOL: Duplicated action name from xml data:  "KritaFill/KisToolFill"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolLine"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolEllipse"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolBrush"
NOT COOL: Duplicated action name from xml data:  "KritaFill/KisToolGradient"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolMeasure"
NOT COOL: Duplicated action name from xml data:  "KritaTransform/KisToolMove"
NOT COOL: Duplicated action name from xml data:  "KarbonCalligraphyTool"
NOT COOL: Duplicated action name from xml data:  "PathTool"
NOT COOL: Duplicated action name from xml data:  "ZoomTool"
NOT COOL: Duplicated action name from xml data:  "ToolReferenceImages"
NOT COOL: Duplicated action name from xml data:  "KritaShape/KisToolKnife"
Bundle "/home/ryann/.local/share/krita/Airbrush2021.bundle" is broken. File "brushes/rake_dotted.png" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/bristles_circle_medium.png" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/chalk.png" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/floor.gih" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/paint_splats.gih" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/rock_pitted.gih" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/rock_scraped.gih" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/scratches_rough.gih" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/splat_dots.png" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/splats_large.gih" is missing
Bundle "/home/ryann/.local/share/krita/Charcoal_KA.bundle" is broken. File "brushes/square_rough.png" is missing
Bundle "/home/ryann/.local/share/krita/Jarry H - Sketch and Lineart brush set.bundle" is broken. File "brushes/abominable_snowman.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/abominable_snowman.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/bristle.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/bristles_grouped.gbr" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/chalk.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/chisel_streaks.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/random_particles.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/square_rough_lightgrey.png" is missing
Bundle "/home/ryann/.local/share/krita/Krita_4_Extras.bundle" is broken. File "brushes/watercolor.gih" is missing
Bundle "/home/ryann/.local/share/krita/wojtryb-v6-tilt-rightHand.bundle" is broken. File "brushes/chalk_chisel_random.gih" is missing
Bundle "/home/ryann/.local/share/krita/wojtryb-v6-tilt-rightHand.bundle" is broken. File "brushes/square_rough.png" is missing
Fontconfig warning: ignoring en_Latn_SG: not a valid region tag
/nix/store/qbczqdijp3vi894827w8ssxys9dw5jra-krita-unwrapped-6.0.0/lib/krita-python-libs/krita added to PYTHONPATH
[BrushSfx] Checking for dependencies
Try to load numpy
Ok!
Try to load sounddevice
Ok!
[BrushSfx] Module initialized without erros
qt.qml.propertyCache.append: Member focusPolicy of the object SliderSpinBoxManipulator_QMLTYPE_52 overrides a member of the base object. Consider renaming it or adding final or override specifier
qt.qml.propertyCache.append: Member focusPolicy of the object SliderSpinBoxContentItem_QMLTYPE_51 overrides a member of the base object. Consider renaming it or adding final or override specifier
qrc:/TextAlign.qml:269:9: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:275:13
qrc:/TextAlign.qml:252:13: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:260:17
qrc:/TextAlign.qml:238:13: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:245:17
qrc:/TextAlign.qml:225:13: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:233:17
qrc:/TextAlign.qml:269:9: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:275:13
qrc:/TextAlign.qml:252:13: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:260:17
qrc:/TextAlign.qml:238:13: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:245:17
qrc:/TextAlign.qml:225:13: QML GroupButton: Binding loop detected for property "icon.color":
qrc:/TextAlign.qml:233:17
qrc:/TextIndent.qml:102:9: QML RowLayout: Binding loop detected for property "height"
qrc:/TextIndent.qml:102:9: QML RowLayout: Binding loop detected for property "height"
QObject::disconnect: wildcard call disconnects from destroyed signal of QAction::help_contents
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QMimeXMLProvider: MimeType is ambiguous between application/x-krita and application/zip
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_painting_assistants
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_assistant_previews
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas_around_cursor
QObject::disconnect: wildcard call disconnects from destroyed signal of KToggleAction::mirror_canvas_around_canvas
qt.xkb.compose: failed to create compose table
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_painting_assistants
QObject::disconnect: wildcard call disconnects from destroyed signal of KisAction::view_toggle_assistant_previews
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
qrc:/SvgTextToolOptions.qml:249: TypeError: Cannot read property 'textType' of null
qrc:/SvgTextToolOptions.qml:42: TypeError: Cannot read property 'optionsModel' of null
qrc:/SvgTextToolOptions.qml:337: TypeError: Cannot read property 'showLineDebug' of null
qrc:/SvgTextToolOptions.qml:342: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:327: TypeError: Cannot read property 'showCharacterDebug' of null
qrc:/SvgTextToolOptions.qml:332: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:321: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:317: TypeError: Cannot read property 'showDebug' of null
qrc:/SvgTextToolOptions.qml:124: TypeError: Cannot read property 'showTextPropertyButton' of null
qrc:/SvgTextToolOptions.qml:74: TypeError: Cannot read property 'optionsModel' of null
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::brush_selector
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::brush_selector
QObject::disconnect: wildcard call disconnects from destroyed signal of KisImage::stroke sample image
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisResourceItemChooser::unnamed
QObject::disconnect: wildcard call disconnects from destroyed signal of KisImage::UI_Shard_Icon
```
### Additional context

I tried the package override you suggested the last time I posted this issue @sifmelcara and it is still an issue specifically with the nix package version. The 6.1 prealpha appimage font selection menu worked, _but so did the 6.0.0 initial appimage font selection menu_

### System metadata

❯ nix-info -m

    system: "x86_64-linux"
    host os: Linux 7.0.1, NixOS, 26.05 (Yarara), 26.05.20260422.0726a0e
    multi-user?: yes
    sandbox: yes
    version: nix-env (Nix) 2.34.6
    nixpkgs: /nix/store/75bkaivfbwq3x8cs7155hag7hs1chjcx-source

### Notify maintainers

@sifmelcara

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514662
