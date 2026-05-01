From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elinks: build with meson
Date: Fri, 01 May 2026 10:10:57 +0000
Message-ID: <515347.c4358836076@nixpkgs.nixlore.dev>
In-Reply-To: <515347@nixpkgs.nixlore.dev>
References: <515347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515347#issuecomment-4358836076
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515347`
Commit: [`db593603f09090ac29e0f0c8e90d313cbd974e16`](https://github.com/NixOS/nixpkgs/commit/db593603f09090ac29e0f0c8e90d313cbd974e16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db593603f09090ac29e0f0c8e90d313cbd974e16..pull/515347/head))
Merge: [`c37cfc08497c51b091858891f7b795d60dd21add`](https://github.com/NixOS/nixpkgs/commit/c37cfc08497c51b091858891f7b795d60dd21add)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/25210428103

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- elinks
- elinks.doc
- elinks.man
- libcss
- libdom
- libsvgtiny
- netsurf-browser

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- elinks
- elinks.doc
- elinks.man
- libcss
- libdom
- libsvgtiny
- netsurf-browser

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- elinks
- elinks.doc
- elinks.man

  :white_check_mark: 4 packages built:

- libcss
- libdom
- libsvgtiny
- netsurf-browser

---

Error logs: `x86_64-darwin`

elinks
<pre>[249/302] Compiling C object src/elinks.p/viewer_viewer.c.o
[250/302] Compiling C object src/elinks.p/vernum.c.o
[251/302] Linking target src/elinks
FAILED: [code=1] src/elinks
clang++  -o src/elinks src/elinks.p/bookmarks_backend_xbel.c.o src/elinks.p/bookmarks_backend_common.c.o src/elinks.p/bookmarks_backend_default.c.o src/elinks.p/bookmarks_bookmarks.c.o src/elinks.p/bookmarks_dialogs.c.o src/elinks.p/cookies_cookies.c.o src/elinks.p/cookies_dialogs.c.o src/elinks.p/cookies_path.c.o src/elinks.p/cookies_parser.c.o src/elinks.p/dom_css_scanner.c.o src/elinks.p/dom_sgml_docbook_docbook.c.o src/elinks.p/dom_sgml_html_html.c.o src/elinks.p/dom_sgml_rss_rss.c.o src/elinks.p/dom_sgml_xbel_xbel.c.o src/elinks.p/dom_sgml_dump.c.o src/elinks.p/dom_sgml_parser.c.o src/elinks.p/dom_sgml_scanner.c.o src/elinks.p/dom_sgml_sgml.c.o src/elinks.p/dom_configuration.c.o src/elinks.p/dom_node.c.o src/elinks.p/dom_select.c.o src/elinks.p/dom_stack.c.o src/elinks.p/dom_scanner.c.o src/elinks.p/formhist_formhist.c.o src/elinks.p/formhist_dialogs.c.o src/elinks.p/globhist_globhist.c.o src/elinks.p/globhist_dialogs.c.o src/elinks.p/scripting_lua_lua.c.o src/elinks.p/scripting_lua_hooks.c.o src/elinks.p/scripting_lua_core.c.o src/elinks.p/scripting_scripting.c.o src/elinks.p/bfu_button.c.o src/elinks.p/bfu_checkbox.c.o src/elinks.p/bfu_dialog.c.o src/elinks.p/bfu_group.c.o src/elinks.p/bfu_hierbox.c.o src/elinks.p/bfu_hotkey.c.o src/elinks.p/bfu_inpfield.c.o src/elinks.p/bfu_inphist.c.o src/elinks.p/bfu_listbox.c.o src/elinks.p/bfu_listmenu.c.o src/elinks.p/bfu_menu.c.o src/elinks.p/bfu_msgbox.c.o src/elinks.p/bfu_style.c.o src/elinks.p/bfu_text.c.o src/elinks.p/bfu_widget.c.o src/elinks.p/bfu_leds.c.o src/elinks.p/cache_cache.c.o src/elinks.p/cache_dialogs.c.o src/elinks.p/config_cmdline.c.o src/elinks.p/config_conf.c.o src/elinks.p/config_dialogs.c.o src/elinks.p/config_domain.c.o src/elinks.p/config_home.c.o src/elinks.p/config_kbdbind.c.o src/elinks.p/config_options.c.o src/elinks.p/config_opttypes.c.o src/elinks.p/config_timer.c.o src/elinks.p/config_urlhist.c.o src/elinks.p/dialogs_document.c.o src/elinks.p/dialogs_download.c.o src/elinks.p/dialogs_edit.c.o src/elinks.p/dialogs_info.c.o src/elinks.p/dialogs_menu.c.o src/elinks.p/dialogs_options.c.o src/elinks.p/dialogs_progress.c.o src/elinks.p/dialogs_status.c.o src/elinks.p/dialogs_tabs.c.o src/elinks.p/document_css_apply.c.o src/elinks.p/document_css_css.c.o src/elinks.p/document_css_parser.c.o src/elinks.p/document_css_property.c.o src/elinks.p/document_css_scanner.c.o src/elinks.p/document_css_stylesheet.c.o src/elinks.p/document_css_value.c.o src/elinks.p/document_dom_renderer.c.o src/elinks.p/document_dom_rss.c.o src/elinks.p/document_dom_source.c.o src/elinks.p/document_dom_util.c.o src/elinks.p/document_libdom_corestrings.c.o src/elinks.p/document_libdom_css.c.o src/elinks.p/document_libdom_doc.c.o src/elinks.p/document_libdom_mapa.c.o src/elinks.p/document_libdom_renderer.c.o src/elinks.p/document_libdom_renderer2.c.o src/elinks.p/document_gemini_renderer.c.o src/elinks.p/document_html_parser_forms.c.o src/elinks.p/document_html_parser_general.c.o src/elinks.p/document_html_parser_link.c.o src/elinks.p/document_html_parser_parse.c.o src/elinks.p/document_html_parser_stack.c.o src/elinks.p/document_html_parser_table.c.o src/elinks.p/document_html_frames.c.o src/elinks.p/document_html_iframes.c.o src/elinks.p/document_html_parse-meta-refresh.c.o src/elinks.p/document_html_parser.c.o src/elinks.p/document_html_renderer.c.o src/elinks.p/document_html_tables.c.o src/elinks.p/document_plain_renderer.c.o src/elinks.p/document_docdata.c.o src/elinks.p/document_document.c.o src/elinks.p/document_format.c.o src/elinks.p/document_forms.c.o src/elinks.p/document_options.c.o src/elinks.p/document_refresh.c.o src/elinks.p/document_renderer.c.o src/elinks.p/encoding_brotli.c.o src/elinks.p/encoding_gzip.c.o src/elinks.p/encoding_lzma.c.o src/elinks.p/encoding_encoding.c.o src/elinks.p/intl_gettext_bindtextdom.c.o src/elinks.p/intl_gettext_dcgettext.c.o src/elinks.p/intl_gettext_dcigettext.c.o src/elinks.p/intl_gettext_dcngettext.c.o src/elinks.p/intl_gettext_dgettext.c.o src/elinks.p/intl_gettext_dngettext.c.o src/elinks.p/intl_gettext_explodename.c.o src/elinks.p/intl_gettext_finddomain.c.o src/elinks.p/intl_gettext_gettext.c.o src/elinks.p/intl_gettext_intl-compat.c.o src/elinks.p/intl_gettext_l10nflist.c.o src/elinks.p/intl_gettext_libintl.c.o src/elinks.p/intl_gettext_loadmsgcat.c.o src/elinks.p/intl_gettext_localcharset.c.o src/elinks.p/intl_gettext_localealias.c.o src/elinks.p/intl_gettext_ngettext.c.o src/elinks.p/intl_gettext_plural.c.o src/elinks.p/intl_gettext_textdomain.c.o src/elinks.p/intl_charsets.c.o src/elinks.p/intl_width.c.o src/elinks.p/main_interlink.c.o src/elinks.p/main_event.c.o src/elinks.p/main_main.c.o src/elinks.p/main_module.c.o src/elinks.p/main_select.c.o src/elinks.p/main_timer.c.o src/elinks.p/main_version.c.o src/elinks.p/mime_backend_mailcap.c.o src/elinks.p/mime_backend_mimetypes.c.o src/elinks.p/mime_backend_common.c.o src/elinks.p/mime_backend_default.c.o src/elinks.p/mime_dialogs.c.o src/elinks.p/mime_mime.c.o src/elinks.p/network_ssl_match-hostname.c.o src/elinks.p/network_ssl_ssl.c.o src/elinks.p/network_ssl_socket.c.o src/elinks.p/network_connection.c.o src/elinks.p/network_dns.c.o src/elinks.p/network_progress.c.o src/elinks.p/network_socket.c.o src/elinks.p/network_state.c.o src/elinks.p/osdep_unix_unix.c.o src/elinks.p/osdep_unix_bsd.c.o src/elinks.p/osdep_getifaddrs.c.o src/elinks.p/osdep_newwin.c.o src/elinks.p/osdep_osdep.c.o src/elinks.p/osdep_signals.c.o src/elinks.p/osdep_stub.c.o src/elinks.p/osdep_sysname.c.o src/elinks.p/protocol_bittorrent_bencoding.c.o src/elinks.p/protocol_bittorrent_bittorrent.c.o src/elinks.p/protocol_bittorrent_common.c.o src/elinks.p/protocol_bittorrent_connection.c.o src/elinks.p/protocol_bittorrent_dialogs.c.o src/elinks.p/protocol_bittorrent_peerconnect.c.o src/elinks.p/protocol_bittorrent_peerwire.c.o src/elinks.p/protocol_bittorrent_piececache.c.o src/elinks.p/protocol_bittorrent_tracker.c.o src/elinks.p/protocol_curl_ftp.c.o src/elinks.p/protocol_curl_gopher.c.o src/elinks.p/protocol_curl_http.c.o src/elinks.p/protocol_finger_finger.c.o src/elinks.p/protocol_ftp_ftp.c.o src/elinks.p/protocol_gemini_codes.c.o src/elinks.p/protocol_gemini_dialog.c.o src/elinks.p/protocol_gemini_gemini.c.o src/elinks.p/protocol_gopher_gopher.c.o src/elinks.p/protocol_nntp_nntp.c.o src/elinks.p/protocol_nntp_connection.c.o src/elinks.p/protocol_nntp_response.c.o src/elinks.p/protocol_rewrite_rewrite.c.o src/elinks.p/protocol_auth_auth.c.o src/elinks.p/protocol_auth_dialogs.c.o src/elinks.p/protocol_auth_digest.c.o src/elinks.p/protocol_file_cgi.c.o src/elinks.p/protocol_file_file.c.o src/elinks.p/protocol_file_mailcap.c.o src/elinks.p/protocol_http_blacklist.c.o src/elinks.p/protocol_http_codes.c.o src/elinks.p/protocol_http_http.c.o src/elinks.p/protocol_http_post.c.o src/elinks.p/protocol_data.c.o src/elinks.p/protocol_ftpparse.c.o src/elinks.p/protocol_about.c.o src/elinks.p/protocol_common.c.o src/elinks.p/protocol_date.c.o src/elinks.p/protocol_header.c.o src/elinks.p/protocol_map.cpp.o src/elinks.p/protocol_protocol.c.o src/elinks.p/protocol_proxy.c.o src/elinks.p/protocol_uri.c.o src/elinks.p/protocol_user.c.o src/elinks.p/session_download.c.o src/elinks.p/session_history.c.o src/elinks.p/session_location.c.o src/elinks.p/session_session.c.o src/elinks.p/session_task.c.o src/elinks.p/terminal_mouse.c.o src/elinks.p/terminal_terminfo.c.o src/elinks.p/terminal_color.c.o src/elinks.p/terminal_draw.c.o src/elinks.p/terminal_event.c.o src/elinks.p/terminal_hardio.c.o src/elinks.p/terminal_image.c.o src/elinks.p/terminal_kbd.c.o src/elinks.p/terminal_screen.c.o src/elinks.p/terminal_tab.c.o src/elinks.p/terminal_terminal.c.o src/elinks.p/terminal_window.c.o src/elinks.p/util_qs_parse_qs_parse.c.o src/elinks.p/util_fastfind.c.o src/elinks.p/util_scanner.c.o src/elinks.p/util_base64.c.o src/elinks.p/util_color.c.o src/elinks.p/util_conv.c.o src/elinks.p/util_env.c.o src/elinks.p/util_error.c.o src/elinks.p/util_file.c.o src/elinks.p/util_hash.c.o src/elinks.p/util_md5.c.o src/elinks.p/util_memlist.c.o src/elinks.p/util_memory.c.o src/elinks.p/util_random.c.o src/elinks.p/util_secsave.c.o src/elinks.p/util_snprintf.c.o src/elinks.p/util_string.c.o src/elinks.p/util_time.c.o src/elinks.p/viewer_dump_dump.c.o src/elinks.p/viewer_text_marks.c.o src/elinks.p/viewer_text_draw.c.o src/elinks.p/viewer_text_form.c.o src/elinks.p/viewer_text_link.c.o src/elinks.p/viewer_text_search.c.o src/elinks.p/viewer_text_textarea.c.o src/elinks.p/viewer_text_view.c.o src/elinks.p/viewer_text_vs.c.o src/elinks.p/viewer_action.c.o src/elinks.p/viewer_timer.c.o src/elinks.p/viewer_viewer.c.o src/elinks.p/vernum.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names /nix/store/j49cq6vbq8jqa2b1bph5g8dz6y3lpwld-zlib-1.3.2-static/lib/libz.a /nix/store/s1a1i7f1ks5biaynjz92z3k9qmav593w-tre-0.9.0/lib/libtre.dylib -Wl,-framework -Wl,CoreFoundation -L/nix/store/s1a1i7f1ks5biaynjz92z3k9qmav593w-tre-0.9.0/lib -lintl /nix/store/9f336l78npy4ipqkyw4wfc3h158mxmzl-openssl-3.6.1/lib/libssl.dylib /nix/store/9f336l78npy4ipqkyw4wfc3h158mxmzl-openssl-3.6.1/lib/libcrypto.dylib /nix/store/ny8z743l0yy270z061nnbp76ggw67w6p-brotli-1.2.0-lib/lib/libbrotlidec.dylib /nix/store/2zw599m6dbsash5ab09g0agghk7mvyri-xz-5.8.3/lib/liblzma.dylib /nix/store/msj3mjpbgm6bn8ddf781x772zjlvr76a-libidn2-2.3.8/lib/libidn2.dylib /nix/store/ilvxgsha4q03lgx85nqig6a0hkxf59ml-curl-8.19.0/lib/libcurl.dylib /nix/store/zxcskcgnpyg9i331q36h5pbc8nd84h6s-libcss-0.9.2/lib/libcss.a /nix/store/akhnyskxa3xlk94bkj532hmyff8zh7kd-libparserutils-0.2.5/lib/libparserutils.a /nix/store/axfpcahzv8qql8qqd6vksbg3xq96bw7z-libwapcaplet-0.4.3/lib/libwapcaplet.a /nix/store/j5iivrmi37yh9f4y64nm8bjipafx9kw4-libdom-0.4.2/lib/libdom.a /nix/store/a3kgzjh453kpf6zfb0lsdcd66wc8dgbf-libhubbub-0.3.8/lib/libhubbub.a -L/nix/store/akhnyskxa3xlk94bkj532hmyff8zh7kd-libparserutils-0.2.5/lib -L/nix/store/axfpcahzv8qql8qqd6vksbg3xq96bw7z-libwapcaplet-0.4.3/lib -L/nix/store/j5iivrmi37yh9f4y64nm8bjipafx9kw4-libdom-0.4.2/lib -L/nix/store/a3kgzjh453kpf6zfb0lsdcd66wc8dgbf-libhubbub-0.3.8/lib -lexpat /nix/store/dkrrzc52w8fkbay341w6w67m4gbqg0cj-lua-5.2.4/lib/liblua.dylib /nix/store/r8xa2fzr3gs20qjkpc07a9fqwy051a7a-expat-2.7.5/lib/libexpat.dylib -Wl,-search_paths_first /nix/store/kn6vg4gkgj2nyjhpf7hz2zpnqrysyi15-ncurses-6.6/lib/libncursesw.dylib
Undefined symbols for architecture x86_64:
  &quot;_iconv&quot;, referenced from:
      _parserutils__filter_process_chunk in libparserutils.a(src_input_filter.o)
      _parserutils__filter_reset in libparserutils.a(src_input_filter.o)
  &quot;_iconv_close&quot;, referenced from:
      _parserutils__filter_destroy in libparserutils.a(src_input_filter.o)
      _filter_set_encoding in libparserutils.a(src_input_filter.o)
  &quot;_iconv_open&quot;, referenced from:
      _filter_set_encoding in libparserutils.a(src_input_filter.o)
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[252/302] Generating doc/keymap-actions.txt with a custom command (wrapped by meson to capture output)
[253/302] Generating doc/keymap-defaults.txt with a custom command (wrapped by meson to capture output)
[254/302] Generating doc/features.txt with a custom command (wrapped by meson to capture output)
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- elinks
- elinks.doc
- elinks.man

  :white_check_mark: 4 packages built:

- libcss
- libdom
- libsvgtiny
- netsurf-browser

---

Error logs: `aarch64-darwin`

elinks
<pre>[248/302] Compiling C object src/elinks.p/viewer_timer.c.o
[249/302] Compiling C object src/elinks.p/vernum.c.o
[250/302] Compiling C object src/elinks.p/viewer_text_view.c.o
[251/302] Linking target src/elinks
FAILED: [code=1] src/elinks
clang++  -o src/elinks src/elinks.p/bookmarks_backend_xbel.c.o src/elinks.p/bookmarks_backend_common.c.o src/elinks.p/bookmarks_backend_default.c.o src/elinks.p/bookmarks_bookmarks.c.o src/elinks.p/bookmarks_dialogs.c.o src/elinks.p/cookies_cookies.c.o src/elinks.p/cookies_dialogs.c.o src/elinks.p/cookies_path.c.o src/elinks.p/cookies_parser.c.o src/elinks.p/dom_css_scanner.c.o src/elinks.p/dom_sgml_docbook_docbook.c.o src/elinks.p/dom_sgml_html_html.c.o src/elinks.p/dom_sgml_rss_rss.c.o src/elinks.p/dom_sgml_xbel_xbel.c.o src/elinks.p/dom_sgml_dump.c.o src/elinks.p/dom_sgml_parser.c.o src/elinks.p/dom_sgml_scanner.c.o src/elinks.p/dom_sgml_sgml.c.o src/elinks.p/dom_configuration.c.o src/elinks.p/dom_node.c.o src/elinks.p/dom_select.c.o src/elinks.p/dom_stack.c.o src/elinks.p/dom_scanner.c.o src/elinks.p/formhist_formhist.c.o src/elinks.p/formhist_dialogs.c.o src/elinks.p/globhist_globhist.c.o src/elinks.p/globhist_dialogs.c.o src/elinks.p/scripting_lua_lua.c.o src/elinks.p/scripting_lua_hooks.c.o src/elinks.p/scripting_lua_core.c.o src/elinks.p/scripting_scripting.c.o src/elinks.p/bfu_button.c.o src/elinks.p/bfu_checkbox.c.o src/elinks.p/bfu_dialog.c.o src/elinks.p/bfu_group.c.o src/elinks.p/bfu_hierbox.c.o src/elinks.p/bfu_hotkey.c.o src/elinks.p/bfu_inpfield.c.o src/elinks.p/bfu_inphist.c.o src/elinks.p/bfu_listbox.c.o src/elinks.p/bfu_listmenu.c.o src/elinks.p/bfu_menu.c.o src/elinks.p/bfu_msgbox.c.o src/elinks.p/bfu_style.c.o src/elinks.p/bfu_text.c.o src/elinks.p/bfu_widget.c.o src/elinks.p/bfu_leds.c.o src/elinks.p/cache_cache.c.o src/elinks.p/cache_dialogs.c.o src/elinks.p/config_cmdline.c.o src/elinks.p/config_conf.c.o src/elinks.p/config_dialogs.c.o src/elinks.p/config_domain.c.o src/elinks.p/config_home.c.o src/elinks.p/config_kbdbind.c.o src/elinks.p/config_options.c.o src/elinks.p/config_opttypes.c.o src/elinks.p/config_timer.c.o src/elinks.p/config_urlhist.c.o src/elinks.p/dialogs_document.c.o src/elinks.p/dialogs_download.c.o src/elinks.p/dialogs_edit.c.o src/elinks.p/dialogs_info.c.o src/elinks.p/dialogs_menu.c.o src/elinks.p/dialogs_options.c.o src/elinks.p/dialogs_progress.c.o src/elinks.p/dialogs_status.c.o src/elinks.p/dialogs_tabs.c.o src/elinks.p/document_css_apply.c.o src/elinks.p/document_css_css.c.o src/elinks.p/document_css_parser.c.o src/elinks.p/document_css_property.c.o src/elinks.p/document_css_scanner.c.o src/elinks.p/document_css_stylesheet.c.o src/elinks.p/document_css_value.c.o src/elinks.p/document_dom_renderer.c.o src/elinks.p/document_dom_rss.c.o src/elinks.p/document_dom_source.c.o src/elinks.p/document_dom_util.c.o src/elinks.p/document_libdom_corestrings.c.o src/elinks.p/document_libdom_css.c.o src/elinks.p/document_libdom_doc.c.o src/elinks.p/document_libdom_mapa.c.o src/elinks.p/document_libdom_renderer.c.o src/elinks.p/document_libdom_renderer2.c.o src/elinks.p/document_gemini_renderer.c.o src/elinks.p/document_html_parser_forms.c.o src/elinks.p/document_html_parser_general.c.o src/elinks.p/document_html_parser_link.c.o src/elinks.p/document_html_parser_parse.c.o src/elinks.p/document_html_parser_stack.c.o src/elinks.p/document_html_parser_table.c.o src/elinks.p/document_html_frames.c.o src/elinks.p/document_html_iframes.c.o src/elinks.p/document_html_parse-meta-refresh.c.o src/elinks.p/document_html_parser.c.o src/elinks.p/document_html_renderer.c.o src/elinks.p/document_html_tables.c.o src/elinks.p/document_plain_renderer.c.o src/elinks.p/document_docdata.c.o src/elinks.p/document_document.c.o src/elinks.p/document_format.c.o src/elinks.p/document_forms.c.o src/elinks.p/document_options.c.o src/elinks.p/document_refresh.c.o src/elinks.p/document_renderer.c.o src/elinks.p/encoding_brotli.c.o src/elinks.p/encoding_gzip.c.o src/elinks.p/encoding_lzma.c.o src/elinks.p/encoding_encoding.c.o src/elinks.p/intl_gettext_bindtextdom.c.o src/elinks.p/intl_gettext_dcgettext.c.o src/elinks.p/intl_gettext_dcigettext.c.o src/elinks.p/intl_gettext_dcngettext.c.o src/elinks.p/intl_gettext_dgettext.c.o src/elinks.p/intl_gettext_dngettext.c.o src/elinks.p/intl_gettext_explodename.c.o src/elinks.p/intl_gettext_finddomain.c.o src/elinks.p/intl_gettext_gettext.c.o src/elinks.p/intl_gettext_intl-compat.c.o src/elinks.p/intl_gettext_l10nflist.c.o src/elinks.p/intl_gettext_libintl.c.o src/elinks.p/intl_gettext_loadmsgcat.c.o src/elinks.p/intl_gettext_localcharset.c.o src/elinks.p/intl_gettext_localealias.c.o src/elinks.p/intl_gettext_ngettext.c.o src/elinks.p/intl_gettext_plural.c.o src/elinks.p/intl_gettext_textdomain.c.o src/elinks.p/intl_charsets.c.o src/elinks.p/intl_width.c.o src/elinks.p/main_interlink.c.o src/elinks.p/main_event.c.o src/elinks.p/main_main.c.o src/elinks.p/main_module.c.o src/elinks.p/main_select.c.o src/elinks.p/main_timer.c.o src/elinks.p/main_version.c.o src/elinks.p/mime_backend_mailcap.c.o src/elinks.p/mime_backend_mimetypes.c.o src/elinks.p/mime_backend_common.c.o src/elinks.p/mime_backend_default.c.o src/elinks.p/mime_dialogs.c.o src/elinks.p/mime_mime.c.o src/elinks.p/network_ssl_match-hostname.c.o src/elinks.p/network_ssl_ssl.c.o src/elinks.p/network_ssl_socket.c.o src/elinks.p/network_connection.c.o src/elinks.p/network_dns.c.o src/elinks.p/network_progress.c.o src/elinks.p/network_socket.c.o src/elinks.p/network_state.c.o src/elinks.p/osdep_unix_unix.c.o src/elinks.p/osdep_unix_bsd.c.o src/elinks.p/osdep_getifaddrs.c.o src/elinks.p/osdep_newwin.c.o src/elinks.p/osdep_osdep.c.o src/elinks.p/osdep_signals.c.o src/elinks.p/osdep_stub.c.o src/elinks.p/osdep_sysname.c.o src/elinks.p/protocol_bittorrent_bencoding.c.o src/elinks.p/protocol_bittorrent_bittorrent.c.o src/elinks.p/protocol_bittorrent_common.c.o src/elinks.p/protocol_bittorrent_connection.c.o src/elinks.p/protocol_bittorrent_dialogs.c.o src/elinks.p/protocol_bittorrent_peerconnect.c.o src/elinks.p/protocol_bittorrent_peerwire.c.o src/elinks.p/protocol_bittorrent_piececache.c.o src/elinks.p/protocol_bittorrent_tracker.c.o src/elinks.p/protocol_curl_ftp.c.o src/elinks.p/protocol_curl_gopher.c.o src/elinks.p/protocol_curl_http.c.o src/elinks.p/protocol_finger_finger.c.o src/elinks.p/protocol_ftp_ftp.c.o src/elinks.p/protocol_gemini_codes.c.o src/elinks.p/protocol_gemini_dialog.c.o src/elinks.p/protocol_gemini_gemini.c.o src/elinks.p/protocol_gopher_gopher.c.o src/elinks.p/protocol_nntp_nntp.c.o src/elinks.p/protocol_nntp_connection.c.o src/elinks.p/protocol_nntp_response.c.o src/elinks.p/protocol_rewrite_rewrite.c.o src/elinks.p/protocol_auth_auth.c.o src/elinks.p/protocol_auth_dialogs.c.o src/elinks.p/protocol_auth_digest.c.o src/elinks.p/protocol_file_cgi.c.o src/elinks.p/protocol_file_file.c.o src/elinks.p/protocol_file_mailcap.c.o src/elinks.p/protocol_http_blacklist.c.o src/elinks.p/protocol_http_codes.c.o src/elinks.p/protocol_http_http.c.o src/elinks.p/protocol_http_post.c.o src/elinks.p/protocol_data.c.o src/elinks.p/protocol_ftpparse.c.o src/elinks.p/protocol_about.c.o src/elinks.p/protocol_common.c.o src/elinks.p/protocol_date.c.o src/elinks.p/protocol_header.c.o src/elinks.p/protocol_map.cpp.o src/elinks.p/protocol_protocol.c.o src/elinks.p/protocol_proxy.c.o src/elinks.p/protocol_uri.c.o src/elinks.p/protocol_user.c.o src/elinks.p/session_download.c.o src/elinks.p/session_history.c.o src/elinks.p/session_location.c.o src/elinks.p/session_session.c.o src/elinks.p/session_task.c.o src/elinks.p/terminal_mouse.c.o src/elinks.p/terminal_terminfo.c.o src/elinks.p/terminal_color.c.o src/elinks.p/terminal_draw.c.o src/elinks.p/terminal_event.c.o src/elinks.p/terminal_hardio.c.o src/elinks.p/terminal_image.c.o src/elinks.p/terminal_kbd.c.o src/elinks.p/terminal_screen.c.o src/elinks.p/terminal_tab.c.o src/elinks.p/terminal_terminal.c.o src/elinks.p/terminal_window.c.o src/elinks.p/util_qs_parse_qs_parse.c.o src/elinks.p/util_fastfind.c.o src/elinks.p/util_scanner.c.o src/elinks.p/util_base64.c.o src/elinks.p/util_color.c.o src/elinks.p/util_conv.c.o src/elinks.p/util_env.c.o src/elinks.p/util_error.c.o src/elinks.p/util_file.c.o src/elinks.p/util_hash.c.o src/elinks.p/util_md5.c.o src/elinks.p/util_memlist.c.o src/elinks.p/util_memory.c.o src/elinks.p/util_random.c.o src/elinks.p/util_secsave.c.o src/elinks.p/util_snprintf.c.o src/elinks.p/util_string.c.o src/elinks.p/util_time.c.o src/elinks.p/viewer_dump_dump.c.o src/elinks.p/viewer_text_marks.c.o src/elinks.p/viewer_text_draw.c.o src/elinks.p/viewer_text_form.c.o src/elinks.p/viewer_text_link.c.o src/elinks.p/viewer_text_search.c.o src/elinks.p/viewer_text_textarea.c.o src/elinks.p/viewer_text_view.c.o src/elinks.p/viewer_text_vs.c.o src/elinks.p/viewer_action.c.o src/elinks.p/viewer_timer.c.o src/elinks.p/viewer_viewer.c.o src/elinks.p/vernum.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names /nix/store/0q24810a42m8kn1n01i49w451g4rxzjb-zlib-1.3.2-static/lib/libz.a /nix/store/d3g79qvm8cx3m565b6i5pz09xihq1xxn-tre-0.9.0/lib/libtre.dylib -Wl,-framework -Wl,CoreFoundation -L/nix/store/d3g79qvm8cx3m565b6i5pz09xihq1xxn-tre-0.9.0/lib -lintl /nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib/libssl.dylib /nix/store/ykkcc3jfp3hhxgvvgji9bkrl174ynldj-openssl-3.6.1/lib/libcrypto.dylib /nix/store/72n4crp92493ly5mls0dy1bcd3y36wpz-brotli-1.2.0-lib/lib/libbrotlidec.dylib /nix/store/w4pi5ia5drldsbg2m4f1clnali91j82n-xz-5.8.3/lib/liblzma.dylib /nix/store/gm13r2bn3x5cacqpv077bq971krlahcx-libidn2-2.3.8/lib/libidn2.dylib /nix/store/12mp5fb651ivly10ka3xiz0098fzfp4c-curl-8.19.0/lib/libcurl.dylib /nix/store/b3i84i1scybax37yvgzkm1wray9zypj6-libcss-0.9.2/lib/libcss.a /nix/store/jlhpcxnlij07c0phi0w2ns0rcx1vhz28-libparserutils-0.2.5/lib/libparserutils.a /nix/store/q3r8yg0wcb31h0mkapls86i2iid45ds9-libwapcaplet-0.4.3/lib/libwapcaplet.a /nix/store/5nmf8r512d3nlwpapsv03bc6gzlj7d22-libdom-0.4.2/lib/libdom.a /nix/store/6026ncjxay9b90w5z7phn6wrh4xl7hc4-libhubbub-0.3.8/lib/libhubbub.a -L/nix/store/jlhpcxnlij07c0phi0w2ns0rcx1vhz28-libparserutils-0.2.5/lib -L/nix/store/q3r8yg0wcb31h0mkapls86i2iid45ds9-libwapcaplet-0.4.3/lib -L/nix/store/5nmf8r512d3nlwpapsv03bc6gzlj7d22-libdom-0.4.2/lib -L/nix/store/6026ncjxay9b90w5z7phn6wrh4xl7hc4-libhubbub-0.3.8/lib -lexpat /nix/store/g51kd60qd5sy992mng8hwdlbg6rmg4c9-lua-5.2.4/lib/liblua.dylib /nix/store/rmklpijj6nxlswblm3zxf2y38mvc8qph-expat-2.7.5/lib/libexpat.dylib -Wl,-search_paths_first /nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib/libncursesw.dylib
Undefined symbols for architecture arm64:
  &quot;_iconv&quot;, referenced from:
      _parserutils__filter_process_chunk in libparserutils.a(src_input_filter.o)
      _parserutils__filter_reset in libparserutils.a(src_input_filter.o)
  &quot;_iconv_close&quot;, referenced from:
      _parserutils__filter_destroy in libparserutils.a(src_input_filter.o)
      _filter_set_encoding in libparserutils.a(src_input_filter.o)
  &quot;_iconv_open&quot;, referenced from:
      _filter_set_encoding in libparserutils.a(src_input_filter.o)
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[252/302] Generating doc/keymap-actions.txt with a custom command (wrapped by meson to capture output)
[253/302] Generating doc/features.txt with a custom command (wrapped by meson to capture output)
ninja: build stopped: subcommand failed.</pre>
