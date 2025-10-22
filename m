From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Wed, 22 Oct 2025 11:09:55 +0000
Message-ID: <453209.r3365304908@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#pullrequestreview-3365304908
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453209`
Commit: `614a43bb4ff766172d58072ef165a81ee9f04dcb`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ahk_x11
- invidious

  :white_check_mark: 21 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

ahk_x11
<pre>warn - Gio::ActionEntry padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusInterfaceVTable padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
warn - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
warn - Gdk - WMDecoration::All (0x1) doesn&#x27;t have all possible bits set (0x7f).
warn - Gdk - WMFunction::All (0x1) doesn&#x27;t have all possible bits set (0x3f).
info - Gtk - No binding config found for Atk-1.0.
warn - Settings#color-hash - Unknown conversion to crystal for GHash
info - Atspi - No binding config found for DBus-1.0.
warn - Atspi - Cache::All (0x3fffffff) doesn&#x27;t have all possible bits set (0x7fffffff).
warn - atspi_accessible_get_attributes - Unknown conversion to crystal for GHash
warn - atspi_document_get_attributes - Unknown conversion to crystal for GHash
warn - atspi_text_get_attribute_run - Unknown conversion to crystal for GHash
warn - atspi_text_get_attributes - Unknown conversion to crystal for GHash
warn - atspi_text_get_default_attributes - Unknown conversion to crystal for GHash
syntax error in &#x27;./harf_buzz-0.0/harf_buzz.cr:7846:20&#x27;: can&#x27;t use variable name &#x27;glyphs_before&#x27; inside assignment to variable &#x27;glyphs_before&#x27;
fatal - Error formating generated files at &#x27;/build/source/lib/gi-crystal/src/auto&#x27;.
make[1]: *** [Makefile:63: lib/configured] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:32: bin/ahk_x11] Error 2</pre>

invidious
<pre>
Overloads are:
 - HTTP::StaticFileHandler#directory_listing(io : IO, request_path : Path, path : Path)
[1/13] Parse
[1/13] Parse
[2/13] Semantic (top level)
[2/13] Semantic (top level)
[3/13] Semantic (new)
[3/13] Semantic (new)
[4/13] Semantic (type declarations)
[4/13] Semantic (type declarations)
[5/13] Semantic (abstract def check)
[5/13] Semantic (abstract def check)
[6/13] Semantic (restrictions augmenter)
[6/13] Semantic (restrictions augmenter)
[7/13] Semantic (ivars initializers)
[7/13] Semantic (ivars initializers)
[8/13] Semantic (cvars initializers)
[8/13] Semantic (cvars initializers)
[9/13] Semantic (main)                   </pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- ahk_x11
- invidious

  :white_check_mark: 21 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `aarch64-linux`

ahk_x11
<pre>warn - g_hash_table_ref - Unknown conversion to crystal for GHash
info - HarfBuzz - No binding config found for freetype2-2.0.
warn - HarfBuzz - Interface constant not supported.
info - Notify - No binding config found for GdkPixbuf-2.0.
info - GdkPixbuf - No binding config found for GModule-2.0.
warn - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
warn - g_cancellable_connect - Callback without user_data!
warn - Gio::ActionEntry padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusInterfaceVTable padding field - Unknown conversion to crystal for fixed size array.
warn - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
info - Gtk - No binding config found for Atk-1.0.
info - gtk_cairo_should_draw_window - No binding config found for cairo-1.0.
warn - Settings#color-hash - Unknown conversion to crystal for GHash
warn - Gdk - WMDecoration::All (0x1) doesn&#x27;t have all possible bits set (0x7f).
warn - Gdk - WMFunction::All (0x1) doesn&#x27;t have all possible bits set (0x3f).
syntax error in &#x27;./harf_buzz-0.0/harf_buzz.cr:7846:20&#x27;: can&#x27;t use variable name &#x27;glyphs_before&#x27; inside assignment to variable &#x27;glyphs_before&#x27;
fatal - Error formating generated files at &#x27;/build/source/lib/gi-crystal/src/auto&#x27;.
make[1]: *** [Makefile:63: lib/configured] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:32: bin/ahk_x11] Error 2</pre>

invidious
<pre>
Overloads are:
 - HTTP::StaticFileHandler#directory_listing(io : IO, request_path : Path, path : Path)
[1/13] Parse
[1/13] Parse
[2/13] Semantic (top level)
[2/13] Semantic (top level)
[3/13] Semantic (new)
[3/13] Semantic (new)
[4/13] Semantic (type declarations)
[4/13] Semantic (type declarations)
[5/13] Semantic (abstract def check)
[5/13] Semantic (abstract def check)
[6/13] Semantic (restrictions augmenter)
[6/13] Semantic (restrictions augmenter)
[7/13] Semantic (ivars initializers)
[7/13] Semantic (ivars initializers)
[8/13] Semantic (cvars initializers)
[8/13] Semantic (cvars initializers)
[9/13] Semantic (main)                   </pre>

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- invidious

  :white_check_mark: 19 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-darwin`

invidious
<pre>[4/13] Semantic (type declarations)
[5/13] Semantic (abstract def check)
[5/13] Semantic (abstract def check)
[6/13] Semantic (restrictions augmenter)
[6/13] Semantic (restrictions augmenter)
[7/13] Semantic (ivars initializers)
[7/13] Semantic (ivars initializers)
[8/13] Semantic (cvars initializers)
[8/13] Semantic (cvars initializers)
[9/13] Semantic (main)
Showing last frame. Use --error-trace for full trace.

In src/ext/kemal_static_file_handler.cr:167:49

 167 | directory_listing(context.response, request_path, file_path)
                                           ^-----------
Error: expected argument #2 to &#x27;Kemal::StaticFileHandler#directory_listing&#x27; to be Path, not String

Overloads are:
 - HTTP::StaticFileHandler#directory_listing(io : IO, request_path : Path, path : Path)</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- invidious

  :white_check_mark: 19 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- coverage-reporter
- crystal (crystal_1_18)
- crystal.bin (crystal_1_18.bin)
- crystal.lib (crystal_1_18.lib)
- crystal2nix
- crystalline
- gi-crystal
- icr
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `aarch64-darwin`

invidious
<pre>[4/13] Semantic (type declarations)
[5/13] Semantic (abstract def check)
[5/13] Semantic (abstract def check)
[6/13] Semantic (restrictions augmenter)
[6/13] Semantic (restrictions augmenter)
[7/13] Semantic (ivars initializers)
[7/13] Semantic (ivars initializers)
[8/13] Semantic (cvars initializers)
[8/13] Semantic (cvars initializers)
[9/13] Semantic (main)
Showing last frame. Use --error-trace for full trace.

In src/ext/kemal_static_file_handler.cr:167:49

 167 | directory_listing(context.response, request_path, file_path)
                                           ^-----------
Error: expected argument #2 to &#x27;Kemal::StaticFileHandler#directory_listing&#x27; to be Path, not String

Overloads are:
 - HTTP::StaticFileHandler#directory_listing(io : IO, request_path : Path, path : Path)</pre>
