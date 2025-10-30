From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Thu, 30 Oct 2025 12:50:04 +0000
Message-ID: <453209.c3467831595@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#issuecomment-3467831595
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453209`
Commit: `78021c7da86d183b3ed85bda08c57e04151bc4c6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ahk_x11

  :white_check_mark: 22 packages built:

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
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ahk_x11

  :white_check_mark: 22 packages built:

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
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---
### `x86_64-darwin`

  :white_check_mark: 20 packages built:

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
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

---
### `aarch64-darwin`

  :white_check_mark: 20 packages built:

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
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

---

Error logs: `x86_64-linux`

ahk_x11
<pre>warn - Gio::DBusSubtreeVTable padding field - Unknown conversion to crystal for fixed size array.
info - Notify - No binding config found for GdkPixbuf-2.0.
warn - gdk_pixbuf_get_options - Unknown conversion to crystal for GHash
info - GdkX11 - No binding config found for cairo-1.0.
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

---

Error logs: `aarch64-linux`

ahk_x11
<pre>warn - g_hash_table_ref - Unknown conversion to crystal for GHash
info - HarfBuzz - No binding config found for freetype2-2.0.
warn - HarfBuzz - Interface constant not supported.
info - GdkX11 - No binding config found for cairo-1.0.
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
