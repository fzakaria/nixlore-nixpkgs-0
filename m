From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kitty on aarch64-darwin
Date: Fri, 03 Oct 2025 16:30:53 +0000
Message-ID: <448279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448279
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `kitty` on aarch64 darwin on `master`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
--snip--
github.com/kovidgoyal/kitty/kittens/diff
github.com/kovidgoyal/kitty/kittens/ask
github.com/kovidgoyal/kitty/tools/cmd/tool
github.com/kovidgoyal/kitty/tools/cmd/completion
github.com/kovidgoyal/kitty/tools/cmd
[91miconutil not found[39m, using png2icns (without retina support) to convert the logo
Using icns type 'is32', mask 's8mk' for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_16x16.png'
Using icns type 'il32', mask 'l8mk' for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_32x32.png'
Using icns type 'ic07' (ARGB) for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_128x128.png'
Using icns type 'ic08' (ARGB) for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_256x256.png'
Using icns type 'ic09' (ARGB) for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_512x512.png'
Saved icns file to kitty/launcher/kitty.app/Contents/Resources/kitty.icns
make -C docs man
make[1]: Entering directory '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs'
sphinx-build -M man "." "_build" -n -q -j auto -T   
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 30] Read-only file system: '/homeless-shelter'
Matplotlib created a temporary cache directory at /private/tmp/nix-build-kitty-0.43.1.drv-0/matplotlib-85j39xz_ because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
[31m/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs/changelog.rst:4069: ERROR: git commit id "8dea5b3" not recognized. [docutils][39;49;00m
[31m/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs/changelog.rst:4184: ERROR: git commit id "ad1109b" not recognized. [docutils][39;49;00m
[31m/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs/changelog.rst:4196: ERROR: git commit id "889ca77" not recognized. [docutils][39;49;00m
make[1]: Leaving directory '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs'
make -C docs html
make[1]: Entering directory '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs'
sphinx-build -M html "." "_build" -n -q -j auto -T   
mkdir -p failed for path /homeless-shelter/.matplotlib: [Errno 30] Read-only file system: '/homeless-shelter'
Matplotlib created a temporary cache directory at /private/tmp/nix-build-kitty-0.43.1.drv-0/matplotlib-jku46lou because there was an issue with the default path (/homeless-shelter/.matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Fontconfig error: Cannot load default config file: No such file: (null)

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
/nix/store/dhp2cxa48kri59insgq38m345w4h95hb-python3.13-sphinxext-opengraph-0.13.0/lib/python3.13/site-packages/sphinxext/opengraph/_social_cards.py:167: UserWarning: Glyph 10084 (\N{HEAVY BLACK HEART}) missing from font(s) Roboto Flex.
  fig.savefig(path, facecolor=None)
/nix/store/dhp2cxa48kri59insgq38m345w4h95hb-python3.13-sphinxext-opengraph-0.13.0/lib/python3.13/site-packages/sphinxext/opengraph/_social_cards.py:167: UserWarning: Glyph 65039 (\N{VARIATION SELECTOR-16}) missing from font(s) Roboto Flex.
  fig.savefig(path, facecolor=None)
make[1]: Leaving directory '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/docs'

[K[1/3] Compiling [32mkitty/launcher/main.c[39m ...
[K[2/3] Compiling [32mkitty/launcher/single-instance.c[39m ...
[K[3/3] Compiling [32mkitty/launcher/cmdline.c[39m ... done

[K[1/1] Linking [32mlauncher[39m ... done
[91miconutil not found[39m, using png2icns (without retina support) to convert the logo
Using icns type 'is32', mask 's8mk' for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_16x16.png'
Using icns type 'il32', mask 'l8mk' for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_32x32.png'
Using icns type 'ic07' (ARGB) for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_128x128.png'
Using icns type 'ic08' (ARGB) for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_256x256.png'
Using icns type 'ic09' (ARGB) for '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/logo/kitty.iconset/icon_512x512.png'
Saved icns file to kitty.app/Contents/Resources/kitty.icns
github.com/kovidgoyal/kitty
github.com/kovidgoyal/kitty/tools/tui/shell_integration
github.com/kovidgoyal/kitty/tools/cli/markup
github.com/kovidgoyal/kitty/tools/tui/loop
github.com/kovidgoyal/kitty/tools/config
github.com/kovidgoyal/kitty/tools/cli
github.com/kovidgoyal/kitty/tools/tui
github.com/kovidgoyal/kitty/kittens/query_terminal
github.com/kovidgoyal/kitty/kittens/desktop_ui
github.com/kovidgoyal/kitty/kittens/themes
github.com/kovidgoyal/kitty/tools/cmd/run_shell
github.com/kovidgoyal/kitty/tools/cmd/update_self
github.com/kovidgoyal/kitty/kittens/hints
github.com/kovidgoyal/kitty/kittens/ssh
github.com/kovidgoyal/kitty/kittens/transfer
github.com/kovidgoyal/kitty/kittens/icat
github.com/kovidgoyal/kitty/tools/cmd/at
github.com/kovidgoyal/kitty/kittens/diff
github.com/kovidgoyal/kitty/tools/cmd/completion
kitty.app successfully built!
buildPhase completed in 1 minutes 20 seconds
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
checking for references to /private/tmp/nix-build-kitty-0.43.1.drv-0/ in /nix/store/kj0dp918ipfvv0y1h39nk7wqfjm5vj1f-kitty-0.43.1...
gzipping man pages under /nix/store/kj0dp918ipfvv0y1h39nk7wqfjm5vj1f-kitty-0.43.1/share/man/
patching script interpreter paths in /nix/store/kj0dp918ipfvv0y1h39nk7wqfjm5vj1f-kitty-0.43.1
stripping (with command strip and flags -S) in  /nix/store/kj0dp918ipfvv0y1h39nk7wqfjm5vj1f-kitty-0.43.1/bin /nix/store/kj0dp918ipfvv0y1h39nk7wqfjm5vj1f-kitty-0.43.1/Applications
checking for references to /private/tmp/nix-build-kitty-0.43.1.drv-0/ in /nix/store/13xhgnbj4ma5w2vajwrnn7bb2qvdyi12-kitty-0.43.1-terminfo...
patching script interpreter paths in /nix/store/13xhgnbj4ma5w2vajwrnn7bb2qvdyi12-kitty-0.43.1-terminfo
checking for references to /private/tmp/nix-build-kitty-0.43.1.drv-0/ in /nix/store/yfxhxivqm513hhchp345lckm0imwq2sc-kitty-0.43.1-shell_integration...
patching script interpreter paths in /nix/store/yfxhxivqm513hhchp345lckm0imwq2sc-kitty-0.43.1-shell_integration
checking for references to /private/tmp/nix-build-kitty-0.43.1.drv-0/ in /nix/store/b7078kjvi1ax9li6kiw3g2d3h3kk5h10-kitty-0.43.1-kitten...
patching script interpreter paths in /nix/store/b7078kjvi1ax9li6kiw3g2d3h3kk5h10-kitty-0.43.1-kitten
stripping (with command strip and flags -S) in  /nix/store/b7078kjvi1ax9li6kiw3g2d3h3kk5h10-kitty-0.43.1-kitten/bin
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
signing /nix/store/kj0dp918ipfvv0y1h39nk7wqfjm5vj1f-kitty-0.43.1
signing /nix/store/13xhgnbj4ma5w2vajwrnn7bb2qvdyi12-kitty-0.43.1-terminfo
signing /nix/store/yfxhxivqm513hhchp345lckm0imwq2sc-kitty-0.43.1-shell_integration
signing /nix/store/b7078kjvi1ax9li6kiw3g2d3h3kk5h10-kitty-0.43.1-kitten
fixupPhase completed in 42 seconds
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
substituteStream() in derivation kitty-0.43.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'kitty_tests/file_transmission.py')
python3 setup.py  test
Running under CI: False
Go packages being tested: tools/tui/graphics tools/cmd/at tools/wcswidth tools/utils kittens/hints kittens/choose_files tools/tui/loop tools/utils/base85 tools/tui/sgr tools/utils/shm kittens/diff tools/utils/humanize tools/tui/subseq tools/tui/shell_integration tools/fzf tools/utils/shlex tools/config tools/simdstring tools/cli kittens/hyperlinked_grep tools/unicode_names tools/tui/readline tools/rsync tools/ignorefiles tools/tui kittens/transfer tools/utils/style kittens/ssh tools/disk_cache
test_backspace (kitty_tests.screen.TestScreen.test_backspace) ... ok
test_backspace_wide_characters (kitty_tests.screen.TestScreen.test_backspace_wide_characters) ... ok
test_bottom_margin (kitty_tests.screen.TestScreen.test_bottom_margin) ... ok
test_char_manipulation (kitty_tests.screen.TestScreen.test_char_manipulation) ... ok
test_color_profile (kitty_tests.screen.TestScreen.test_color_profile) ... ok
test_color_stack (kitty_tests.screen.TestScreen.test_color_stack) ... ok
test_cursor_after_resize (kitty_tests.screen.TestScreen.test_cursor_after_resize) ... ok
test_cursor_hidden (kitty_tests.screen.TestScreen.test_cursor_hidden) ... ok
test_cursor_movement (kitty_tests.screen.TestScreen.test_cursor_movement) ... ok
test_da1 (kitty_tests.screen.TestScreen.test_da1) ... ok
test_detect_url (kitty_tests.screen.TestScreen.test_detect_url) ... ok
test_dirty_lines (kitty_tests.screen.TestScreen.test_dirty_lines) ... ok
test_draw_char (kitty_tests.screen.TestScreen.test_draw_char) ... ok
test_draw_fast (kitty_tests.screen.TestScreen.test_draw_fast) ... ok
test_emoji_skin_tone_modifiers (kitty_tests.screen.TestScreen.test_emoji_skin_tone_modifiers) ... ok
test_erase_in_screen (kitty_tests.screen.TestScreen.test_erase_in_screen) ... ok
test_hyperlinks (kitty_tests.screen.TestScreen.test_hyperlinks) ... ok
test_key_encoding_flags_stack (kitty_tests.screen.TestScreen.test_key_encoding_flags_stack) ... ok
test_margins (kitty_tests.screen.TestScreen.test_margins) ... ok
test_multi_cursors (kitty_tests.screen.TestScreen.test_multi_cursors) ... ok
test_osc_52 (kitty_tests.screen.TestScreen.test_osc_52) ... ok
test_pagerhist (kitty_tests.screen.TestScreen.test_pagerhist) ... ok
test_pointer_shapes (kitty_tests.screen.TestScreen.test_pointer_shapes) ... ok
test_prompt_marking (kitty_tests.screen.TestScreen.test_prompt_marking) ... ok
test_regional_indicators (kitty_tests.screen.TestScreen.test_regional_indicators) ... ok
test_rep (kitty_tests.screen.TestScreen.test_rep) ... ok
test_resize (kitty_tests.screen.TestScreen.test_resize) ... ok
test_scrollback_fill_after_resize (kitty_tests.screen.TestScreen.test_scrollback_fill_after_resize) ... ok
test_selection_as_text (kitty_tests.screen.TestScreen.test_selection_as_text) ... ok
test_serialize (kitty_tests.screen.TestScreen.test_serialize) ... ok
test_sgr (kitty_tests.screen.TestScreen.test_sgr) ... ok
test_soft_hyphen (kitty_tests.screen.TestScreen.test_soft_hyphen) ... ok
test_tab_stops (kitty_tests.screen.TestScreen.test_tab_stops) ... ok
test_top_and_bottom_margin (kitty_tests.screen.TestScreen.test_top_and_bottom_margin) ... ok
test_top_margin (kitty_tests.screen.TestScreen.test_top_margin) ... ok
test_user_marking (kitty_tests.screen.TestScreen.test_user_marking) ... ok
test_variation_selectors (kitty_tests.screen.TestScreen.test_variation_selectors) ... ok
test_wrapping_serialization (kitty_tests.screen.TestScreen.test_wrapping_serialization) ... ok
test_writing_with_cursor_on_trailer_of_wide_character (kitty_tests.screen.TestScreen.test_writing_with_cursor_on_trailer_of_wide_character) ... ok
test_zwj (kitty_tests.screen.TestScreen.test_zwj) ... ok
test_cli_parsing (kitty_tests.options.TestConfParsing.test_cli_parsing) ... ok
test_conf_parsing (kitty_tests.options.TestConfParsing.test_conf_parsing) ... ok
test_launcher (kitty_tests.options.TestConfParsing.test_launcher) ... ok
test_animation_frame_loading (kitty_tests.graphics.TestGraphics.test_animation_frame_loading) ... ok
test_cached_rgba_conversion (kitty_tests.graphics.TestGraphics.test_cached_rgba_conversion) ... ok
test_disk_cache (kitty_tests.graphics.TestGraphics.test_disk_cache) ... ok
test_gr_delete (kitty_tests.graphics.TestGraphics.test_gr_delete) ... ok
test_gr_operations_with_numbers (kitty_tests.graphics.TestGraphics.test_gr_operations_with_numbers) ... ok
test_gr_reset (kitty_tests.graphics.TestGraphics.test_gr_reset) ... ok
test_gr_scroll (kitty_tests.graphics.TestGraphics.test_gr_scroll) ... ok
test_graphics_quota_enforcement (kitty_tests.graphics.TestGraphics.test_graphics_quota_enforcement) ... ok
test_image_layer_grouping (kitty_tests.graphics.TestGraphics.test_image_layer_grouping) ... ok
test_image_parents (kitty_tests.graphics.TestGraphics.test_image_parents) ... ok
test_image_put (kitty_tests.graphics.TestGraphics.test_image_put) ... ok
test_load_images (kitty_tests.graphics.TestGraphics.test_load_images) ... ok
test_load_png (kitty_tests.graphics.TestGraphics.test_load_png) ... ok
test_load_png_simple (kitty_tests.graphics.TestGraphics.test_load_png_simple) ... ok
test_suppressing_gr_command_responses (kitty_tests.graphics.TestGraphics.test_suppressing_gr_command_responses) ... ok
test_unicode_placeholders (kitty_tests.graphics.TestGraphics.test_unicode_placeholders) ... ok
test_unicode_placeholders_3rd_combining_char (kitty_tests.graphics.TestGraphics.test_unicode_placeholders_3rd_combining_char) ... ok
test_unicode_placeholders_multiple_placements (kitty_tests.graphics.TestGraphics.test_unicode_placeholders_multiple_placements) ... ok
test_unicode_placeholders_scroll (kitty_tests.graphics.TestGraphics.test_unicode_placeholders_scroll) ... ok
test_xor_data (kitty_tests.graphics.TestGraphics.test_xor_data) ... ok
test_shm_with_kitten (kitty_tests.shm.SHMTest.test_shm_with_kitten) ... ok
test_all_kitten_names (kitty_tests.check_build.TestBuild.test_all_kitten_names) ... ok
test_ca_certificates (kitty_tests.check_build.TestBuild.test_ca_certificates) ... skipped 'CA certificates are only tested on frozen builds'
test_docs_url (kitty_tests.check_build.TestBuild.test_docs_url) ... ok
test_exe (kitty_tests.check_build.TestBuild.test_exe) ... ok
test_filesystem_locations (kitty_tests.check_build.TestBuild.test_filesystem_locations) ... ok
test_glfw_modules (kitty_tests.check_build.TestBuild.test_glfw_modules) ... ok
test_launcher_ensures_stdio (kitty_tests.check_build.TestBuild.test_launcher_ensures_stdio) ... ok
test_loading_extensions (kitty_tests.check_build.TestBuild.test_loading_extensions) ... ok
test_loading_shaders (kitty_tests.check_build.TestBuild.test_loading_shaders) ... ok
test_completion (kitty_tests.completion.TestCompletion.test_completion) ... ok
test_layout_operations (kitty_tests.layout.TestLayout.test_layout_operations) ... ok
test_overlay_layout_operations (kitty_tests.layout.TestLayout.test_overlay_layout_operations) ... ok
test_splits (kitty_tests.layout.TestLayout.test_splits) ... ok
test_num_users (kitty_tests.utmp.UTMPTest.test_num_users) ... ok
test_file_get (kitty_tests.file_transmission.TestFileTransmission.test_file_get) ... ok
test_parse_ftc (kitty_tests.file_transmission.TestFileTransmission.test_parse_ftc) ... ok
test_rsync_hashers (kitty_tests.file_transmission.TestFileTransmission.test_rsync_hashers) ... ok
test_rsync_roundtrip (kitty_tests.file_transmission.TestFileTransmission.test_rsync_roundtrip) ... ok
test_transfer_receive (kitty_tests.file_transmission.TestFileTransmission.test_transfer_receive) ... ok
test_atexit (kitty_tests.atexit.Atexit.test_atexit) ... ok
test_go_atexit (kitty_tests.atexit.Atexit.test_go_atexit) ... ok
test_encode_key_event (kitty_tests.keys.TestKeys.test_encode_key_event) ... ok
test_encode_mouse_event (kitty_tests.keys.TestKeys.test_encode_mouse_event) ... ok
test_mapping (kitty_tests.keys.TestKeys.test_mapping) ... ok
test_base64 (kitty_tests.parser.TestParser.test_base64) ... ok
test_charsets (kitty_tests.parser.TestParser.test_charsets) ... ok
test_csi_code_rep (kitty_tests.parser.TestParser.test_csi_code_rep) ... ok
test_csi_codes (kitty_tests.parser.TestParser.test_csi_codes) ... ok
test_dcs_codes (kitty_tests.parser.TestParser.test_dcs_codes) ... ok
test_deccara (kitty_tests.parser.TestParser.test_deccara) ... ok
test_esc_codes (kitty_tests.parser.TestParser.test_esc_codes) ... ok
test_find_either_of_two_bytes (kitty_tests.parser.TestParser.test_find_either_of_two_bytes) ... ok
test_graphics_command (kitty_tests.parser.TestParser.test_graphics_command) ... ok
test_osc_codes (kitty_tests.parser.TestParser.test_osc_codes) ... ok
test_oth_codes (kitty_tests.parser.TestParser.test_oth_codes) ... ok
test_parser_threading (kitty_tests.parser.TestParser.test_parser_threading) ... ok
test_simple_parsing (kitty_tests.parser.TestParser.test_simple_parsing) ... ok
test_utf8_simd_decode (kitty_tests.parser.TestParser.test_utf8_simd_decode) ... ok
test_ansi_repr (kitty_tests.datatypes.TestDataTypes.test_ansi_repr) ... ok
test_bracketed_paste_sanitizer (kitty_tests.datatypes.TestDataTypes.test_bracketed_paste_sanitizer) ... ok
test_expand_ansi_c_escapes (kitty_tests.datatypes.TestDataTypes.test_expand_ansi_c_escapes) ... ok
test_historybuf (kitty_tests.datatypes.TestDataTypes.test_historybuf) ... ok
test_line (kitty_tests.datatypes.TestDataTypes.test_line) ... ok
test_linebuf (kitty_tests.datatypes.TestDataTypes.test_linebuf) ... ok
test_notify_identifier_sanitization (kitty_tests.datatypes.TestDataTypes.test_notify_identifier_sanitization) ... ok
test_replace_c0_codes (kitty_tests.datatypes.TestDataTypes.test_replace_c0_codes) ... ok
test_rewrap_narrower (kitty_tests.datatypes.TestDataTypes.test_rewrap_narrower) ... ok
test_rewrap_simple (kitty_tests.datatypes.TestDataTypes.test_rewrap_simple) ... ok
test_rewrap_wider (kitty_tests.datatypes.TestDataTypes.test_rewrap_wider) ... ok
test_shlex_split (kitty_tests.datatypes.TestDataTypes.test_shlex_split) ... ok
test_single_key (kitty_tests.datatypes.TestDataTypes.test_single_key) ... ok
test_split_into_graphemes (kitty_tests.datatypes.TestDataTypes.test_split_into_graphemes) ... ok
test_strip_csi (kitty_tests.datatypes.TestDataTypes.test_strip_csi) ... ok
test_to_color (kitty_tests.datatypes.TestDataTypes.test_to_color) ... ok
test_url_at (kitty_tests.datatypes.TestDataTypes.test_url_at) ... ok
test_utils (kitty_tests.datatypes.TestDataTypes.test_utils) ... 
ok
test_elliptic_curve_data_exchange (kitty_tests.crypto.TestCrypto.test_elliptic_curve_data_exchange) ... ok
test_multicell (kitty_tests.multicell.TestMulticell.test_multicell) ... ok
test_search_query_parser (kitty_tests.search_query_parser.TestSQP.test_search_query_parser) ... ok
test_line_edit (kitty_tests.tui.TestTUI.test_line_edit) ... ok
test_multiprocessing_spawn (kitty_tests.tui.TestTUI.test_multiprocessing_spawn) ... ok
test_mouse_selection (kitty_tests.mouse.TestMouse.test_mouse_selection) ... ok
test_desktop_notify (kitty_tests.notifications.TestNotifications.test_desktop_notify) ... [6.928] Ignoring invalid base64 encoded data in notification request
[6.928] Ignoring invalid base64 encoded data in notification request
[6.929] Ignoring invalid base64 encoded data in notification request
[6.929] Ignoring invalid base64 encoded data in notification request
[6.929] Received incomplete encoded data for notification request
[6.929] Received incomplete encoded data for notification request
[6.929] Received incomplete encoded data for notification request
[6.929] Received incomplete encoded data for notification request
[6.930] Received incomplete encoded data for notification request
[6.930] Received incomplete encoded data for notification request
[6.930] Received incomplete encoded data for notification request
[6.930] Received incomplete encoded data for notification request
ok
test_parsing_of_open_actions (kitty_tests.open_actions.TestOpenActions.test_parsing_of_open_actions) ... ok
test_basic_pty_operations (kitty_tests.ssh.SSHKitten.test_basic_pty_operations) ... ok
test_ssh_bootstrap_with_different_launchers (kitty_tests.ssh.SSHKitten.test_ssh_bootstrap_with_different_launchers) ... ok
test_ssh_copy (kitty_tests.ssh.SSHKitten.test_ssh_copy) ... test_ssh_copy failed, retrying in 2 seconds
ERROR
test_ssh_env_vars (kitty_tests.ssh.SSHKitten.test_ssh_env_vars) ... test_ssh_env_vars failed, retrying in 2 seconds
ERROR
test_ssh_leading_data (kitty_tests.ssh.SSHKitten.test_ssh_leading_data) ... test_ssh_leading_data failed, retrying in 2 seconds
ERROR
test_ssh_login_shell_detection (kitty_tests.ssh.SSHKitten.test_ssh_login_shell_detection) ... test_ssh_login_shell_detection failed, retrying in 2 seconds
skipped 'Skipping login shell detection as login shell is set to nologin'
test_ssh_shell_integration (kitty_tests.ssh.SSHKitten.test_ssh_shell_integration) ... test_ssh_shell_integration failed, retrying in 2 seconds
ERROR
test_base64_streaming_decoder (kitty_tests.clipboard.TestClipboard.test_base64_streaming_decoder) ... ok
test_clipboard_write_request (kitty_tests.clipboard.TestClipboard.test_clipboard_write_request) ... ok
test_box_drawing (kitty_tests.fonts.Rendering.test_box_drawing) ... ok
test_coalesce_symbol_maps (kitty_tests.fonts.Rendering.test_coalesce_symbol_maps) ... ok
test_emoji_presentation (kitty_tests.fonts.Rendering.test_emoji_presentation) ... ok
test_font_rendering (kitty_tests.fonts.Rendering.test_font_rendering) ... ok
test_rendering_colrv1 (kitty_tests.fonts.Rendering.test_rendering_colrv1) ... skipped 'COLRv1 is only supported on Linux'
test_scaled_box_drawing (kitty_tests.fonts.Rendering.test_scaled_box_drawing) ... ok
test_scaled_font_drawing (kitty_tests.fonts.Rendering.test_scaled_font_drawing) ... ok
test_shaping (kitty_tests.fonts.Rendering.test_shaping) ... ok
test_sprite_map (kitty_tests.fonts.Rendering.test_sprite_map) ... ok
test_font_selection (kitty_tests.fonts.Selection.test_font_selection) ... ok
test_bash_integration (kitty_tests.shell_integration.ShellIntegration.test_bash_integration) ... ok
test_zsh_integration (kitty_tests.shell_integration.ShellIntegration.test_zsh_integration) ... FAIL
test_bash_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_bash_integration) ... ok
test_zsh_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_zsh_integration) ... FAIL
test_os_window_size_calculation (kitty_tests.glfw.TestGLFW.test_os_window_size_calculation) ... ok
test_utf_8_strndup (kitty_tests.glfw.TestGLFW.test_utf_8_strndup) ... skipped 'Skipping test on macOS because glfw-cocoa.so is not built with backend_utils'

======================================================================
ERROR: test_ssh_copy (kitty_tests.ssh.SSHKitten.test_ssh_copy)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 236, in wrapper
    return func(*args, **kwargs)
    args = (<kitty_tests.ssh.SSHKitten testMethod=test_ssh_copy>,)
    attempt = 1
    func = <function SSHKitten.test_ssh_copy at 0x118baa5c0>
    kwargs = {}
    max_attempts = 2
    sleep_duration = 2
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 95, in test_ssh_copy
    self.check_bootstrap(
    ~~~~~~~~~~~~~~~~~~~~^
        sh, remote_home, test_script='env; exit 0', SHELL_INTEGRATION_VALUE='', conf=conf, home=local_home,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
    conf = 'copy simple-file\ncopy s1\ncopy --symlink-strategy=keep-path s2\ncopy --dest=a/sfa simple-file\ncopy --glob g.*\ncopy --exclude **/w.* --exclude **/r d1\n'
    local_home = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmp8xd26qyn'
    remote_home = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpyo5ls9e3'
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_copy>
    sh = 'zsh'
    simple_data = 'rkjlhfwf9whoaa'
    touch = <function SSHKitten.test_ssh_copy.<locals>.touch at 0x11a8cbd80>
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 259, in check_bootstrap
    pty.wait_till(check_untar_or_fail, timeout=60)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    SHELL_INTEGRATION_VALUE = ''
    check_untar_or_fail = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94c180>
    conf = 'copy simple-file\ncopy s1\ncopy --symlink-strategy=keep-path s2\ncopy --dest=a/sfa simple-file\ncopy --glob g.*\ncopy --exclude **/w.* --exclude **/r d1\n\nshell_integration disabled\ninterpreter zsh'
    env = {'PATH': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty_tests/kitty/launcher:/nix/store/yc7mj2h6kh2cm4h61v57c5qmycaq4x2z-pkg-config-wrapper-0.29.2/bin:/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin:/nix/store/lh9ma31109cr25ykqgs0vbymqxczaqif-ncurses-6.5-dev/bin:/nix/store/r2nxv2gamv2hi4s6klngl1gnw72smn59-ncurses-6.5/bin:/nix/store/aak0cackjwx3m4jidhcbryx3x611lf4s-python3.13-sphinx-8.2.3/bin:/nix/store/779jilh7cx59nmbhgrgj88q3s6pgpx4w-python3.13-babel-2.17.0/bin:/nix/store/l7m6b6ilagq3i12185d9s0jrj05wkx6d-python3.13-docutils-0.21.2/bin:/nix/store/c61w67wiv8kdhjd3nbhqcsirraahi45v-python3.13-pygments-2.19.2/bin:/nix/store/wn5cd8hv9a5if6bdm2n7rc11s9jhlr3k-python3.13-charset-normalizer-3.4.3/bin:/nix/store/wi6x7anr21niz0zaf4077pf7a6qj56xd-go-1.24.7/bin:/nix/store/cfm4as8nkch96r192xnvpwf76anm2y5z-freetype-2.13.3-dev/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/lkmn6dhdrp63sk8hxz8qbrn7jvs7m7hq-brotli-1.1.0/bin:/nix/store/j3gk85dqzh86hprf774rsfkrbpahh9hv-libpng-apng-1.6.49-dev/bin:/nix/store/bcj2g7rj8hfx0vh19hnqmmwb15azfkrn-fontconfig-2.16.2-bin/bin:/nix/store/vvmj4m5rjkqgkqf0h0a2gdfxsv2fcxa6-imagemagick-7.1.2-3-dev/bin:/nix/store/3l3cdqp6bk47m43s87k0qaivvj9r10kp-curl-8.14.1-dev/bin:/nix/store/9b19bmk88i4lhambf9pfiz6d5bh85qdd-krb5-1.22.1-dev/bin:/nix/store/bjywvcj44l7mwcw0kwa2a8xxrxsj4cyl-krb5-1.22.1/bin:/nix/store/gcp69s3c8n8y7p1jb9jas40cs8irhsqm-nghttp2-1.66.0/bin:/nix/store/kcfpkk46hg31gvqfnmxnzvc7yzdqh8x1-libidn2-2.3.8-bin/bin:/nix/store/bpawzvf8z4yjmwr3zc7haxhv99sl8s2a-openssl-3.5.1-bin/bin:/nix/store/jbnq9w5qwxrncsas0rcxmfiwk8rlz0p3-libpsl-0.21.5/bin:/nix/store/ngm8423dg7m82jf79fh3dxy5wl3izjgg-zstd-1.5.7-bin/bin:/nix/store/lik04w1qipzcdpzclr8z44bzm9xfmvii-zstd-1.5.7/bin:/nix/store/daqkbhfb98im7w73lk61irbydq1lpq2n-curl-8.14.1-bin/bin:/nix/store/xkl6cil82h6zcgq424jqymcpnzc91k51-libjpeg-turbo-3.1.1-bin/bin:/nix/store/wcbmazl1mf86y9rs2rrxrrpwdpzfzxfj-lcms2-2.17-bin/bin:/nix/store/c42jg5jjdi7pp56mk8676ryyfwchl1jw-libwebp-1.6.0/bin:/nix/store/qc2myhih95iq2whgwkac7dqslwv8y3va-fftw-double-3.3.10-dev/bin:/nix/store/8dji84x7jv7qhcvn8l740ms6calxwmv8-imagemagick-7.1.2-3/bin:/nix/store/dj41zqrvvjjsaqksrmdym0xpxx3skcp4-libicns-0.8.1-unstable-2022-04-10/bin:/nix/store/dgfikfjky3nq6gycpd08fyvmr7ww1j7j-bash-interactive-5.3p3/bin:/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/bin:/nix/store/n70vpg0vrb7pg38h54v231shkcfixqlq-fish-4.1.1/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/ndbm68y3iz6n5ckyah7bg5v5c38v0y6p-groff-1.23.0/bin:/nix/store/cwdz2vy0kkc17aw2s1b3sw7wspy8rs7j-gettext-0.25.1/bin:/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin:/nix/store/50cb6vjpl9drrqmi72s6w5rbhfr6phkl-clang-19.1.7/bin:/nix/store/y9wq3jvp6qqgy9x3k4nb2rzpgz34l2ya-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/y7sd8l0kx34yply8v0x8ly9zxpf97798-cctools-binutils-darwin-1010.6/bin:/nix/store/bqmp8jcg2acdx48rkcqfjkaiabydfqz6-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/w4p211279zwl31c6qq4pxn3qldh4qad1-findutils-4.10.0/bin:/nix/store/9h9zdg66b3mc87ibp1rwlsvivdd4xnf7-diffutils-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/7hwv75x7zqw0bzyrg0b3n86ilafx4qbd-gawk-5.3.2/bin:/nix/store/3l2jw31r5051xiwmz5gr2d71lwb8zv5d-gnutar-1.35/bin:/nix/store/aclgh7rs80wmap44vb8z0jkskmkl8pzd-gzip-1.14/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/sjxx5p05vzq7xam62h21cyzkbyb1amvd-gnumake-4.4.1/bin:/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin:/nix/store/lf4h22kw1rk5gyljkg3i0fd81s7ydm32-patch-2.8/bin:/nix/store/4r0yd8fwb7g1xqz85w6jnhvcs8hy4yj5-xz-5.8.1-bin/bin:/nix/store/a53hizw26hv9z8k6hgml55shi3aym3xh-file-5.45/bin', 'HOME': '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpyo5ls9e3', 'TERM': 'xterm-kitty', 'TERMINFO': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/terminfo', 'KITTY_SHELL_INTEGRATION': 'enabled', 'KITTY_INSTALLATION_DIR': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source', 'BASH_SILENCE_DEPRECATION_WARNING': '1', 'PYTHONDONTWRITEBYTECODE': '1', 'WEZTERM_SHELL_SKIP_ALL': '1', 'LANG': 'en_US.UTF-8'}
    home = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmp8xd26qyn'
    home_dir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpyo5ls9e3'
    launcher = 'sh'
    login_shell = ''
    pre_data = ''
    pty = <kitty_tests.PTY object at 0x11a77ead0>
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_copy>
    sh = 'zsh'
    test_script = 'echo "UNTAR_DONE"; env; exit 0'
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 430, in wait_till
    raise TimeoutError(f'Timed out after {timeout} seconds: {msg}. {self.screen_contents_for_error()}')
    end_time = 557763.52482825
    msg = 'The condition was not met'
    q = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94c180>
    self = <kitty_tests.PTY object at 0x11a77ead0>
    timeout = 60
    timeout_msg = None
TimeoutError: Timed out after 60 seconds: The condition was not met. Screen contents as repr:
'/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n'
Screen contents:
/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment

======================================================================
ERROR: test_ssh_env_vars (kitty_tests.ssh.SSHKitten.test_ssh_env_vars)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 236, in wrapper
    return func(*args, **kwargs)
    args = (<kitty_tests.ssh.SSHKitten testMethod=test_ssh_env_vars>,)
    attempt = 1
    func = <function SSHKitten.test_ssh_env_vars at 0x118baa700>
    kwargs = {}
    max_attempts = 2
    sleep_duration = 2
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 137, in test_ssh_env_vars
    pty = self.check_bootstrap(
        sh, tdir, test_script='env; pwd; exit 0', SHELL_INTEGRATION_VALUE='', conf=conf
    )
    conf = '\ncwd $HOME/cwd\nenv A=AAA\nenv TSET=$A-$(echo no)-`echo no2` !Q5 "something else"\nenv COLORTERM\n'
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_env_vars>
    sh = 'zsh'
    tdir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmppu6yh6k9'
    tset = '$A-$(echo no)-`echo no2` !Q5 "something else"'
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 259, in check_bootstrap
    pty.wait_till(check_untar_or_fail, timeout=60)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    SHELL_INTEGRATION_VALUE = ''
    check_untar_or_fail = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94c360>
    conf = '\ncwd $HOME/cwd\nenv A=AAA\nenv TSET=$A-$(echo no)-`echo no2` !Q5 "something else"\nenv COLORTERM\n\nshell_integration disabled\ninterpreter zsh'
    env = {'PATH': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty_tests/kitty/launcher:/nix/store/yc7mj2h6kh2cm4h61v57c5qmycaq4x2z-pkg-config-wrapper-0.29.2/bin:/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin:/nix/store/lh9ma31109cr25ykqgs0vbymqxczaqif-ncurses-6.5-dev/bin:/nix/store/r2nxv2gamv2hi4s6klngl1gnw72smn59-ncurses-6.5/bin:/nix/store/aak0cackjwx3m4jidhcbryx3x611lf4s-python3.13-sphinx-8.2.3/bin:/nix/store/779jilh7cx59nmbhgrgj88q3s6pgpx4w-python3.13-babel-2.17.0/bin:/nix/store/l7m6b6ilagq3i12185d9s0jrj05wkx6d-python3.13-docutils-0.21.2/bin:/nix/store/c61w67wiv8kdhjd3nbhqcsirraahi45v-python3.13-pygments-2.19.2/bin:/nix/store/wn5cd8hv9a5if6bdm2n7rc11s9jhlr3k-python3.13-charset-normalizer-3.4.3/bin:/nix/store/wi6x7anr21niz0zaf4077pf7a6qj56xd-go-1.24.7/bin:/nix/store/cfm4as8nkch96r192xnvpwf76anm2y5z-freetype-2.13.3-dev/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/lkmn6dhdrp63sk8hxz8qbrn7jvs7m7hq-brotli-1.1.0/bin:/nix/store/j3gk85dqzh86hprf774rsfkrbpahh9hv-libpng-apng-1.6.49-dev/bin:/nix/store/bcj2g7rj8hfx0vh19hnqmmwb15azfkrn-fontconfig-2.16.2-bin/bin:/nix/store/vvmj4m5rjkqgkqf0h0a2gdfxsv2fcxa6-imagemagick-7.1.2-3-dev/bin:/nix/store/3l3cdqp6bk47m43s87k0qaivvj9r10kp-curl-8.14.1-dev/bin:/nix/store/9b19bmk88i4lhambf9pfiz6d5bh85qdd-krb5-1.22.1-dev/bin:/nix/store/bjywvcj44l7mwcw0kwa2a8xxrxsj4cyl-krb5-1.22.1/bin:/nix/store/gcp69s3c8n8y7p1jb9jas40cs8irhsqm-nghttp2-1.66.0/bin:/nix/store/kcfpkk46hg31gvqfnmxnzvc7yzdqh8x1-libidn2-2.3.8-bin/bin:/nix/store/bpawzvf8z4yjmwr3zc7haxhv99sl8s2a-openssl-3.5.1-bin/bin:/nix/store/jbnq9w5qwxrncsas0rcxmfiwk8rlz0p3-libpsl-0.21.5/bin:/nix/store/ngm8423dg7m82jf79fh3dxy5wl3izjgg-zstd-1.5.7-bin/bin:/nix/store/lik04w1qipzcdpzclr8z44bzm9xfmvii-zstd-1.5.7/bin:/nix/store/daqkbhfb98im7w73lk61irbydq1lpq2n-curl-8.14.1-bin/bin:/nix/store/xkl6cil82h6zcgq424jqymcpnzc91k51-libjpeg-turbo-3.1.1-bin/bin:/nix/store/wcbmazl1mf86y9rs2rrxrrpwdpzfzxfj-lcms2-2.17-bin/bin:/nix/store/c42jg5jjdi7pp56mk8676ryyfwchl1jw-libwebp-1.6.0/bin:/nix/store/qc2myhih95iq2whgwkac7dqslwv8y3va-fftw-double-3.3.10-dev/bin:/nix/store/8dji84x7jv7qhcvn8l740ms6calxwmv8-imagemagick-7.1.2-3/bin:/nix/store/dj41zqrvvjjsaqksrmdym0xpxx3skcp4-libicns-0.8.1-unstable-2022-04-10/bin:/nix/store/dgfikfjky3nq6gycpd08fyvmr7ww1j7j-bash-interactive-5.3p3/bin:/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/bin:/nix/store/n70vpg0vrb7pg38h54v231shkcfixqlq-fish-4.1.1/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/ndbm68y3iz6n5ckyah7bg5v5c38v0y6p-groff-1.23.0/bin:/nix/store/cwdz2vy0kkc17aw2s1b3sw7wspy8rs7j-gettext-0.25.1/bin:/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin:/nix/store/50cb6vjpl9drrqmi72s6w5rbhfr6phkl-clang-19.1.7/bin:/nix/store/y9wq3jvp6qqgy9x3k4nb2rzpgz34l2ya-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/y7sd8l0kx34yply8v0x8ly9zxpf97798-cctools-binutils-darwin-1010.6/bin:/nix/store/bqmp8jcg2acdx48rkcqfjkaiabydfqz6-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/w4p211279zwl31c6qq4pxn3qldh4qad1-findutils-4.10.0/bin:/nix/store/9h9zdg66b3mc87ibp1rwlsvivdd4xnf7-diffutils-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/7hwv75x7zqw0bzyrg0b3n86ilafx4qbd-gawk-5.3.2/bin:/nix/store/3l2jw31r5051xiwmz5gr2d71lwb8zv5d-gnutar-1.35/bin:/nix/store/aclgh7rs80wmap44vb8z0jkskmkl8pzd-gzip-1.14/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/sjxx5p05vzq7xam62h21cyzkbyb1amvd-gnumake-4.4.1/bin:/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin:/nix/store/lf4h22kw1rk5gyljkg3i0fd81s7ydm32-patch-2.8/bin:/nix/store/4r0yd8fwb7g1xqz85w6jnhvcs8hy4yj5-xz-5.8.1-bin/bin:/nix/store/a53hizw26hv9z8k6hgml55shi3aym3xh-file-5.45/bin', 'HOME': '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmppu6yh6k9', 'TERM': 'xterm-kitty', 'TERMINFO': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/terminfo', 'KITTY_SHELL_INTEGRATION': 'enabled', 'KITTY_INSTALLATION_DIR': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source', 'BASH_SILENCE_DEPRECATION_WARNING': '1', 'PYTHONDONTWRITEBYTECODE': '1', 'WEZTERM_SHELL_SKIP_ALL': '1', 'LANG': 'en_US.UTF-8'}
    home = ''
    home_dir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmppu6yh6k9'
    launcher = 'sh'
    login_shell = ''
    pre_data = ''
    pty = <kitty_tests.PTY object at 0x11a71bb50>
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_env_vars>
    sh = 'zsh'
    test_script = 'echo "UNTAR_DONE"; env; pwd; exit 0'
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 430, in wait_till
    raise TimeoutError(f'Timed out after {timeout} seconds: {msg}. {self.screen_contents_for_error()}')
    end_time = 557885.847888458
    msg = 'The condition was not met'
    q = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94c360>
    self = <kitty_tests.PTY object at 0x11a71bb50>
    timeout = 60
    timeout_msg = None
TimeoutError: Timed out after 60 seconds: The condition was not met. Screen contents as repr:
'/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n'
Screen contents:
/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment

======================================================================
ERROR: test_ssh_leading_data (kitty_tests.ssh.SSHKitten.test_ssh_leading_data)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 236, in wrapper
    return func(*args, **kwargs)
    args = (<kitty_tests.ssh.SSHKitten testMethod=test_ssh_leading_data>,)
    attempt = 1
    func = <function SSHKitten.test_ssh_leading_data at 0x118baa980>
    kwargs = {}
    max_attempts = 2
    sleep_duration = 2
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 164, in test_ssh_leading_data
    pty = self.check_bootstrap(
        sh, tdir, test_script=script,
        SHELL_INTEGRATION_VALUE='', pre_data='before_tarfile')
    script = 'echo "ld:$leading_data"; exit 0'
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_leading_data>
    sh = 'zsh'
    tdir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpvftezty9'
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 259, in check_bootstrap
    pty.wait_till(check_untar_or_fail, timeout=60)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    SHELL_INTEGRATION_VALUE = ''
    check_untar_or_fail = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94c0e0>
    conf = '\nshell_integration disabled\ninterpreter zsh'
    env = {'PATH': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty_tests/kitty/launcher:/nix/store/yc7mj2h6kh2cm4h61v57c5qmycaq4x2z-pkg-config-wrapper-0.29.2/bin:/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin:/nix/store/lh9ma31109cr25ykqgs0vbymqxczaqif-ncurses-6.5-dev/bin:/nix/store/r2nxv2gamv2hi4s6klngl1gnw72smn59-ncurses-6.5/bin:/nix/store/aak0cackjwx3m4jidhcbryx3x611lf4s-python3.13-sphinx-8.2.3/bin:/nix/store/779jilh7cx59nmbhgrgj88q3s6pgpx4w-python3.13-babel-2.17.0/bin:/nix/store/l7m6b6ilagq3i12185d9s0jrj05wkx6d-python3.13-docutils-0.21.2/bin:/nix/store/c61w67wiv8kdhjd3nbhqcsirraahi45v-python3.13-pygments-2.19.2/bin:/nix/store/wn5cd8hv9a5if6bdm2n7rc11s9jhlr3k-python3.13-charset-normalizer-3.4.3/bin:/nix/store/wi6x7anr21niz0zaf4077pf7a6qj56xd-go-1.24.7/bin:/nix/store/cfm4as8nkch96r192xnvpwf76anm2y5z-freetype-2.13.3-dev/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/lkmn6dhdrp63sk8hxz8qbrn7jvs7m7hq-brotli-1.1.0/bin:/nix/store/j3gk85dqzh86hprf774rsfkrbpahh9hv-libpng-apng-1.6.49-dev/bin:/nix/store/bcj2g7rj8hfx0vh19hnqmmwb15azfkrn-fontconfig-2.16.2-bin/bin:/nix/store/vvmj4m5rjkqgkqf0h0a2gdfxsv2fcxa6-imagemagick-7.1.2-3-dev/bin:/nix/store/3l3cdqp6bk47m43s87k0qaivvj9r10kp-curl-8.14.1-dev/bin:/nix/store/9b19bmk88i4lhambf9pfiz6d5bh85qdd-krb5-1.22.1-dev/bin:/nix/store/bjywvcj44l7mwcw0kwa2a8xxrxsj4cyl-krb5-1.22.1/bin:/nix/store/gcp69s3c8n8y7p1jb9jas40cs8irhsqm-nghttp2-1.66.0/bin:/nix/store/kcfpkk46hg31gvqfnmxnzvc7yzdqh8x1-libidn2-2.3.8-bin/bin:/nix/store/bpawzvf8z4yjmwr3zc7haxhv99sl8s2a-openssl-3.5.1-bin/bin:/nix/store/jbnq9w5qwxrncsas0rcxmfiwk8rlz0p3-libpsl-0.21.5/bin:/nix/store/ngm8423dg7m82jf79fh3dxy5wl3izjgg-zstd-1.5.7-bin/bin:/nix/store/lik04w1qipzcdpzclr8z44bzm9xfmvii-zstd-1.5.7/bin:/nix/store/daqkbhfb98im7w73lk61irbydq1lpq2n-curl-8.14.1-bin/bin:/nix/store/xkl6cil82h6zcgq424jqymcpnzc91k51-libjpeg-turbo-3.1.1-bin/bin:/nix/store/wcbmazl1mf86y9rs2rrxrrpwdpzfzxfj-lcms2-2.17-bin/bin:/nix/store/c42jg5jjdi7pp56mk8676ryyfwchl1jw-libwebp-1.6.0/bin:/nix/store/qc2myhih95iq2whgwkac7dqslwv8y3va-fftw-double-3.3.10-dev/bin:/nix/store/8dji84x7jv7qhcvn8l740ms6calxwmv8-imagemagick-7.1.2-3/bin:/nix/store/dj41zqrvvjjsaqksrmdym0xpxx3skcp4-libicns-0.8.1-unstable-2022-04-10/bin:/nix/store/dgfikfjky3nq6gycpd08fyvmr7ww1j7j-bash-interactive-5.3p3/bin:/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/bin:/nix/store/n70vpg0vrb7pg38h54v231shkcfixqlq-fish-4.1.1/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/ndbm68y3iz6n5ckyah7bg5v5c38v0y6p-groff-1.23.0/bin:/nix/store/cwdz2vy0kkc17aw2s1b3sw7wspy8rs7j-gettext-0.25.1/bin:/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin:/nix/store/50cb6vjpl9drrqmi72s6w5rbhfr6phkl-clang-19.1.7/bin:/nix/store/y9wq3jvp6qqgy9x3k4nb2rzpgz34l2ya-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/y7sd8l0kx34yply8v0x8ly9zxpf97798-cctools-binutils-darwin-1010.6/bin:/nix/store/bqmp8jcg2acdx48rkcqfjkaiabydfqz6-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/w4p211279zwl31c6qq4pxn3qldh4qad1-findutils-4.10.0/bin:/nix/store/9h9zdg66b3mc87ibp1rwlsvivdd4xnf7-diffutils-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/7hwv75x7zqw0bzyrg0b3n86ilafx4qbd-gawk-5.3.2/bin:/nix/store/3l2jw31r5051xiwmz5gr2d71lwb8zv5d-gnutar-1.35/bin:/nix/store/aclgh7rs80wmap44vb8z0jkskmkl8pzd-gzip-1.14/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/sjxx5p05vzq7xam62h21cyzkbyb1amvd-gnumake-4.4.1/bin:/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin:/nix/store/lf4h22kw1rk5gyljkg3i0fd81s7ydm32-patch-2.8/bin:/nix/store/4r0yd8fwb7g1xqz85w6jnhvcs8hy4yj5-xz-5.8.1-bin/bin:/nix/store/a53hizw26hv9z8k6hgml55shi3aym3xh-file-5.45/bin', 'HOME': '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpvftezty9', 'TERM': 'xterm-kitty', 'TERMINFO': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/terminfo', 'KITTY_SHELL_INTEGRATION': 'enabled', 'KITTY_INSTALLATION_DIR': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source', 'BASH_SILENCE_DEPRECATION_WARNING': '1', 'PYTHONDONTWRITEBYTECODE': '1', 'WEZTERM_SHELL_SKIP_ALL': '1', 'LANG': 'en_US.UTF-8'}
    home = ''
    home_dir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpvftezty9'
    launcher = 'sh'
    login_shell = ''
    pre_data = 'before_tarfile'
    pty = <kitty_tests.PTY object at 0x11a789b80>
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_leading_data>
    sh = 'zsh'
    test_script = 'echo "UNTAR_DONE"; echo "ld:$leading_data"; exit 0'
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 430, in wait_till
    raise TimeoutError(f'Timed out after {timeout} seconds: {msg}. {self.screen_contents_for_error()}')
    end_time = 558008.145284291
    msg = 'The condition was not met'
    q = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94c0e0>
    self = <kitty_tests.PTY object at 0x11a789b80>
    timeout = 60
    timeout_msg = None
TimeoutError: Timed out after 60 seconds: The condition was not met. Screen contents as repr:
'/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n'
Screen contents:
/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment

======================================================================
ERROR: test_ssh_shell_integration (kitty_tests.ssh.SSHKitten.test_ssh_shell_integration)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 236, in wrapper
    return func(*args, **kwargs)
    args = (<kitty_tests.ssh.SSHKitten testMethod=test_ssh_shell_integration>,)
    attempt = 1
    func = <function SSHKitten.test_ssh_shell_integration at 0x118baac00>
    kwargs = {}
    max_attempts = 2
    sleep_duration = 2
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 206, in test_ssh_shell_integration
    pty = self.check_bootstrap(sh, tdir, login_shell)
    login_shell = 'zsh'
    ok_login_shell = 'zsh'
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_shell_integration>
    sh = 'zsh'
    tdir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpupks_a72'
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/ssh.py", line 259, in check_bootstrap
    pty.wait_till(check_untar_or_fail, timeout=60)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    SHELL_INTEGRATION_VALUE = 'enabled'
    check_untar_or_fail = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94d620>
    conf = '\nlogin_shell zsh\nshell_integration enabled\ninterpreter zsh'
    env = {'PATH': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty_tests/kitty/launcher:/nix/store/yc7mj2h6kh2cm4h61v57c5qmycaq4x2z-pkg-config-wrapper-0.29.2/bin:/nix/store/i8r431v9g2hwh9g0kkp2lrgd426szgnq-python3-3.13.7/bin:/nix/store/lh9ma31109cr25ykqgs0vbymqxczaqif-ncurses-6.5-dev/bin:/nix/store/r2nxv2gamv2hi4s6klngl1gnw72smn59-ncurses-6.5/bin:/nix/store/aak0cackjwx3m4jidhcbryx3x611lf4s-python3.13-sphinx-8.2.3/bin:/nix/store/779jilh7cx59nmbhgrgj88q3s6pgpx4w-python3.13-babel-2.17.0/bin:/nix/store/l7m6b6ilagq3i12185d9s0jrj05wkx6d-python3.13-docutils-0.21.2/bin:/nix/store/c61w67wiv8kdhjd3nbhqcsirraahi45v-python3.13-pygments-2.19.2/bin:/nix/store/wn5cd8hv9a5if6bdm2n7rc11s9jhlr3k-python3.13-charset-normalizer-3.4.3/bin:/nix/store/wi6x7anr21niz0zaf4077pf7a6qj56xd-go-1.24.7/bin:/nix/store/cfm4as8nkch96r192xnvpwf76anm2y5z-freetype-2.13.3-dev/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/lkmn6dhdrp63sk8hxz8qbrn7jvs7m7hq-brotli-1.1.0/bin:/nix/store/j3gk85dqzh86hprf774rsfkrbpahh9hv-libpng-apng-1.6.49-dev/bin:/nix/store/bcj2g7rj8hfx0vh19hnqmmwb15azfkrn-fontconfig-2.16.2-bin/bin:/nix/store/vvmj4m5rjkqgkqf0h0a2gdfxsv2fcxa6-imagemagick-7.1.2-3-dev/bin:/nix/store/3l3cdqp6bk47m43s87k0qaivvj9r10kp-curl-8.14.1-dev/bin:/nix/store/9b19bmk88i4lhambf9pfiz6d5bh85qdd-krb5-1.22.1-dev/bin:/nix/store/bjywvcj44l7mwcw0kwa2a8xxrxsj4cyl-krb5-1.22.1/bin:/nix/store/gcp69s3c8n8y7p1jb9jas40cs8irhsqm-nghttp2-1.66.0/bin:/nix/store/kcfpkk46hg31gvqfnmxnzvc7yzdqh8x1-libidn2-2.3.8-bin/bin:/nix/store/bpawzvf8z4yjmwr3zc7haxhv99sl8s2a-openssl-3.5.1-bin/bin:/nix/store/jbnq9w5qwxrncsas0rcxmfiwk8rlz0p3-libpsl-0.21.5/bin:/nix/store/ngm8423dg7m82jf79fh3dxy5wl3izjgg-zstd-1.5.7-bin/bin:/nix/store/lik04w1qipzcdpzclr8z44bzm9xfmvii-zstd-1.5.7/bin:/nix/store/daqkbhfb98im7w73lk61irbydq1lpq2n-curl-8.14.1-bin/bin:/nix/store/xkl6cil82h6zcgq424jqymcpnzc91k51-libjpeg-turbo-3.1.1-bin/bin:/nix/store/wcbmazl1mf86y9rs2rrxrrpwdpzfzxfj-lcms2-2.17-bin/bin:/nix/store/c42jg5jjdi7pp56mk8676ryyfwchl1jw-libwebp-1.6.0/bin:/nix/store/qc2myhih95iq2whgwkac7dqslwv8y3va-fftw-double-3.3.10-dev/bin:/nix/store/8dji84x7jv7qhcvn8l740ms6calxwmv8-imagemagick-7.1.2-3/bin:/nix/store/dj41zqrvvjjsaqksrmdym0xpxx3skcp4-libicns-0.8.1-unstable-2022-04-10/bin:/nix/store/dgfikfjky3nq6gycpd08fyvmr7ww1j7j-bash-interactive-5.3p3/bin:/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/bin:/nix/store/n70vpg0vrb7pg38h54v231shkcfixqlq-fish-4.1.1/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/ndbm68y3iz6n5ckyah7bg5v5c38v0y6p-groff-1.23.0/bin:/nix/store/cwdz2vy0kkc17aw2s1b3sw7wspy8rs7j-gettext-0.25.1/bin:/nix/store/zzx6cfl99zknfrj9v7lmrshwzslfjv26-clang-wrapper-19.1.7/bin:/nix/store/50cb6vjpl9drrqmi72s6w5rbhfr6phkl-clang-19.1.7/bin:/nix/store/y9wq3jvp6qqgy9x3k4nb2rzpgz34l2ya-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/y7sd8l0kx34yply8v0x8ly9zxpf97798-cctools-binutils-darwin-1010.6/bin:/nix/store/bqmp8jcg2acdx48rkcqfjkaiabydfqz6-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/wbs75n9ffs3ac1pmn4fc7wqs0m9r1z3c-coreutils-9.7/bin:/nix/store/w4p211279zwl31c6qq4pxn3qldh4qad1-findutils-4.10.0/bin:/nix/store/9h9zdg66b3mc87ibp1rwlsvivdd4xnf7-diffutils-3.12/bin:/nix/store/zanfww82nmlb4b7mgblb779awsqb5rj7-gnused-4.9/bin:/nix/store/l3hfn2n5c4p1i32vmvhvy0qbscy5jdil-gnugrep-3.12/bin:/nix/store/7hwv75x7zqw0bzyrg0b3n86ilafx4qbd-gawk-5.3.2/bin:/nix/store/3l2jw31r5051xiwmz5gr2d71lwb8zv5d-gnutar-1.35/bin:/nix/store/aclgh7rs80wmap44vb8z0jkskmkl8pzd-gzip-1.14/bin:/nix/store/vi2yr1i69n1gmqf7v3qj7sfa589rsnzg-bzip2-1.0.8-bin/bin:/nix/store/sjxx5p05vzq7xam62h21cyzkbyb1amvd-gnumake-4.4.1/bin:/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin:/nix/store/lf4h22kw1rk5gyljkg3i0fd81s7ydm32-patch-2.8/bin:/nix/store/4r0yd8fwb7g1xqz85w6jnhvcs8hy4yj5-xz-5.8.1-bin/bin:/nix/store/a53hizw26hv9z8k6hgml55shi3aym3xh-file-5.45/bin', 'HOME': '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpupks_a72', 'TERM': 'xterm-kitty', 'TERMINFO': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source/terminfo', 'KITTY_SHELL_INTEGRATION': 'enabled', 'KITTY_INSTALLATION_DIR': '/private/tmp/nix-build-kitty-0.43.1.drv-0/source', 'BASH_SILENCE_DEPRECATION_WARNING': '1', 'PYTHONDONTWRITEBYTECODE': '1', 'WEZTERM_SHELL_SKIP_ALL': '1', 'LANG': 'en_US.UTF-8'}
    home = ''
    home_dir = '/private/tmp/nix-build-kitty-0.43.1.drv-0/tmpupks_a72'
    launcher = 'sh'
    login_shell = 'zsh'
    pre_data = ''
    pty = <kitty_tests.PTY object at 0x11a8b0f30>
    self = <kitty_tests.ssh.SSHKitten testMethod=test_ssh_shell_integration>
    sh = 'zsh'
    test_script = 'echo "UNTAR_DONE"; '
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 430, in wait_till
    raise TimeoutError(f'Timed out after {timeout} seconds: {msg}. {self.screen_contents_for_error()}')
    end_time = 558132.498290625
    msg = 'The condition was not met'
    q = <function SSHKitten.check_bootstrap.<locals>.check_untar_or_fail at 0x11a94d620>
    self = <kitty_tests.PTY object at 0x11a8b0f30>
    timeout = 60
    timeout_msg = None
TimeoutError: Timed out after 60 seconds: The condition was not met. Screen contents as repr:
'/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n'
Screen contents:
/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment

======================================================================
FAIL: test_zsh_integration (kitty_tests.shell_integration.ShellIntegration.test_zsh_integration)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 128, in test_zsh_integration
    pty.wait_till(lambda: pty.screen.cursor.shape == CURSOR_BEAM)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ps1 = 'left>'
    pty = <kitty_tests.PTY object at 0x11a8e7e30>
    q = 'left>                                                                                                                                                                         <right'
    rps1 = '<right'
    self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_zsh_integration>
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 430, in wait_till
    raise TimeoutError(f'Timed out after {timeout} seconds: {msg}. {self.screen_contents_for_error()}')
    end_time = 558144.286653958
    msg = 'The condition was not met'
    q = <function ShellIntegration.test_zsh_integration.<locals>.<lambda> at 0x11a94d940>
    self = <kitty_tests.PTY object at 0x11a8e7e30>
    timeout = 10
    timeout_msg = None
TimeoutError: Timed out after 10 seconds: The condition was not met. Screen contents as repr:
'/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\nleft>                                                                                                                                                                         <right\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n'
Screen contents:
/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment
left>                                                                                                                                                                         <right

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 130, in test_zsh_integration
    raise AssertionError(f'Cursor was not changed to beam. Screen contents: {repr(pty.screen_contents())}') from e
    ps1 = 'left>'
    pty = <kitty_tests.PTY object at 0x11a8e7e30>
    q = 'left>                                                                                                                                                                         <right'
    rps1 = '<right'
    self = <kitty_tests.shell_integration.ShellIntegration testMethod=test_zsh_integration>
AssertionError: Cursor was not changed to beam. Screen contents: '/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\nleft>                                                                                                                                                                         <right'

======================================================================
FAIL: test_zsh_integration (kitty_tests.shell_integration.ShellIntegrationWithKitten.test_zsh_integration)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 128, in test_zsh_integration
    pty.wait_till(lambda: pty.screen.cursor.shape == CURSOR_BEAM)
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ps1 = 'left>'
    pty = <kitty_tests.PTY object at 0x11d9b1440>
    q = 'left>                                                                                                                                                                         <right'
    rps1 = '<right'
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_zsh_integration>
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/__init__.py", line 430, in wait_till
    raise TimeoutError(f'Timed out after {timeout} seconds: {msg}. {self.screen_contents_for_error()}')
    end_time = 558156.320262083
    msg = 'The condition was not met'
    q = <function ShellIntegration.test_zsh_integration.<locals>.<lambda> at 0x11d997e20>
    self = <kitty_tests.PTY object at 0x11d9b1440>
    timeout = 10
    timeout_msg = None
TimeoutError: Timed out after 10 seconds: The condition was not met. Screen contents as repr:
'/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\nleft>                                                                                                                                                                         <right\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n'
Screen contents:
/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment
left>                                                                                                                                                                         <right

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/private/tmp/nix-build-kitty-0.43.1.drv-0/source/kitty/launcher/kitty.app/Contents/MacOS/../../../../../kitty_tests/shell_integration.py", line 130, in test_zsh_integration
    raise AssertionError(f'Cursor was not changed to beam. Screen contents: {repr(pty.screen_contents())}') from e
    ps1 = 'left>'
    pty = <kitty_tests.PTY object at 0x11d9b1440>
    q = 'left>                                                                                                                                                                         <right'
    rps1 = '<right'
    self = <kitty_tests.shell_integration.ShellIntegrationWithKitten testMethod=test_zsh_integration>
AssertionError: Cursor was not changed to beam. Screen contents: '/nix/store/i8c3lvyjcciljizv5bbign9rgfkzk0fh-zsh-5.9/etc/zshenv:.:8: no such file or directory: /etc/set-environment\nleft>                                                                                                                                                                         <right'

----------------------------------------------------------------------
Ran 153 tests in 522.823s

FAILED (failures=2, errors=4, skipped=4)
All Go tests succeeded, ran in 523.9 seconds
[31mError[39m: Some tests failed!
make: *** [Makefile:16: test] Error 1
```
### Additional context

I can't find the Hydra build, my search query keeps timing out

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/ii5jnrp0j1whxs12z46ya4yzcp7f6y8g-nixpkgs/nixpkgs`

### Notify maintainers

@tex @rvolosatovs @Luflosi @kashw2 @leiserfg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448279
