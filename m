From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.2.0 -> 2.3.1
Date: Wed, 26 Nov 2025 04:52:18 +0000
Message-ID: <465150.c3579102557@nixpkgs.nixlore.dev>
In-Reply-To: <465150@nixpkgs.nixlore.dev>
References: <465150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465150#issuecomment-3579102557
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would love any suggestions about a better way to fix that json error aside from just making no-deprecated ~an error~ a warning.

Flutter Error
```
[  +38 ms] [357/373] Building CXX object plugins/flutter_secure_storage_linux/CMakeFiles/flutter_secure_storage_linux_plugin.dir/flutter_secure23:50:20 [75/1896$
gin.cc.o
[        ] FAILED: [code=1] plugins/flutter_secure_storage_linux/CMakeFiles/flutter_secure_storage_linux_plugin.dir/flutter_secure_storage_linux_plugin.cc.o
[   +4 ms] /nix/store/sqlnjj8c3n3si3sjnadhdbcwgrk97g2w-clang-wrapper-21.1.2/bin/clang++ -DAPPLICATION_ID=\"chat.fluffy.fluffychat\" -DFLUTTER_PLUGIN_IMPL -DNDEBU
G -Dflutter_secure_storage_linux_plugin_EXPORTS -I/build/source/linux/flutter/ephemeral -isystem /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/incl
ude/gio-unix-2.0 -isystem /nix/store/g1zvzj5msg1d92jj2z9hn3b9n68rp8ap-glib-2.86.1-dev/include/glib-2.0 -isystem /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-
2.86.1/lib/glib-2.0/include -isystem /nix/store/i2f6g9090vx5qnyik1hd74wan7zyvj71-libsecret-0.21.7-dev/include/libsecret-1 -isystem /nix/store/r9qybwam7v4sj4b6jya
vb7dm97hhprm9-gtk+3-3.24.51-dev/include/gtk-3.0 -isystem /nix/store/8hmax96hh41z898iwc2alj3rwi1yqb72-at-spi2-core-2.58.1-dev/include/atk-1.0 -isystem /nix/store/
kx95a2drx2mgkxb61k65xlvp0dcbpsly-cairo-1.18.4-dev/include/cairo -isystem /nix/store/zykjcxzj7mg1x325xxfnrymf50daqvgb-freetype-2.13.3-dev/include/freetype2 -isyst
em /nix/store/y66pci58v5axqy1zyfw6ny2akl2hfmc1-gdk-pixbuf-2.44.4-dev/include/gdk-pixbuf-2.0 -isystem /nix/store/why5pbcax1xhy1g18qbhh54l3zvm8csl-pango-1.57.0-dev
/include/pango-1.0 -isystem /nix/store/fyf45yywbqkfzli3k153lngkkdhk7w58-harfbuzz-12.1.0-dev/include/harfbuzz -isystem /nix/store/sbhg4bnrg0l22936dbwrnl33vzd3kcmf
-libx11-1.8.12-dev/include -isystem /nix/store/l7mab2s2kjsz2pz8dfgvh39af7w7gji1-xorgproto-2024.1/include -isystem /nix/store/hqvsiah013yzb17b13fn18fpqk7m13cg-zli
b-1.3.1-dev/include -O3 -DNDEBUG -fPIC -fvisibility=hidden -Wall -Werror -O3 -MD -MT plugins/flutter_secure_storage_linux/CMakeFiles/flutter_secure_storage_linux
_plugin.dir/flutter_secure_storage_linux_plugin.cc.o -MF plugins/flutter_secure_storage_linux/CMakeFiles/flutter_secure_storage_linux_plugin.dir/flutter_secure_s
torage_linux_plugin.cc.o.d -o plugins/flutter_secure_storage_linux/CMakeFiles/flutter_secure_storage_linux_plugin.dir/flutter_secure_storage_linux_plugin.cc.o -c
 /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/flutter_secure_storage_linux_plugin.cc
[        ] In file included from /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/flutter_secure_storage_linux_plugin.cc
:2:
[        ] In file included from /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/include/Secret.hpp:2:
[        ] /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/include/json.hpp:24392:35: error: identifier '_json' precede
d by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
[        ]  24392 | inline nlohmann::json operator "" _json(const char* s, std::size_t n)
[        ]        |                       ~~~~~~~~~~~~^~~~~
[        ]        |                       operator""_json
[        ] /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/include/json.hpp:24400:49: error: identifier '_json_pointer'
 preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
[        ]  24400 | inline nlohmann::json::json_pointer operator "" _json_pointer(const char* s, std::size_t n)
[        ]        |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
[        ]        |                                     operator""_json_pointer
[        ] /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/include/json.hpp:24464:58: error: identifier '_json' precede
d by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
[        ]  24464 |     using nlohmann::literals::json_literals::operator "" _json; // NOLINT(misc-unused-using-decls,google-global-names-in-headers)
[        ]        |                                              ~~~~~~~~~~~~^~~~~
[        ]        |                                              operator""_json
[        ] /build/source/linux/flutter/ephemeral/.plugin_symlinks/flutter_secure_storage_linux/linux/include/json.hpp:24465:58: error: identifier '_json_pointer'
 preceded by whitespace in a literal operator declaration is deprecated [-Werror,-Wdeprecated-literal-operator]
[        ]  24465 |     using nlohmann::literals::json_literals::operator "" _json_pointer; //NOLINT(misc-unused-using-decls,google-global-names-in-headers)
[        ]        |                                              ~~~~~~~~~~~~^~~~~~~~~~~~~
[        ]        |                                              operator""_json_pointer
[        ] 4 errors generated.
```
