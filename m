From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.*: enable packages that build on aarch64-darwin
Date: Fri, 08 May 2026 10:50:54 +0000
Message-ID: <513246.c4405832765@nixpkgs.nixlore.dev>
In-Reply-To: <513246@nixpkgs.nixlore.dev>
References: <513246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513246#issuecomment-4405832765
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513246`
Commit: `d14c80e68e023ac9aaefbd269a6dacf97d34a6cc`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 5 packages failed to build:

- haskellPackages.gi-adwaita
- haskellPackages.gi-adwaita.doc
- libdbusmenu-gtk2
- quassel
- quasselClient

  :white_check_mark: 84 packages built:

- haskell.package-list
- haskellPackages.FTGL
- haskellPackages.FTGL.doc
- haskellPackages.SDL-mixer
- haskellPackages.SDL-mixer.data
- haskellPackages.SDL-mixer.doc
- haskellPackages.SDL-mpeg
- haskellPackages.SDL-mpeg.data
- haskellPackages.SDL-mpeg.doc
- haskellPackages.VulkanMemoryAllocator
- haskellPackages.VulkanMemoryAllocator.doc
- haskellPackages.bindings-sane
- haskellPackages.bindings-sane.doc
- haskellPackages.cpuid
- haskellPackages.cpuid.doc
- haskellPackages.cpython
- haskellPackages.cpython.doc
- haskellPackages.crc32c
- haskellPackages.crc32c.doc
- haskellPackages.gbnet-hs
- haskellPackages.gbnet-hs.doc
- haskellPackages.ghcjs-base
- haskellPackages.ghcjs-base.doc
- haskellPackages.ghcjs-dom-javascript
- haskellPackages.ghcjs-dom-javascript.doc
- haskellPackages.gi-dbusmenu
- haskellPackages.gi-dbusmenu.doc
- haskellPackages.gi-dbusmenugtk3
- haskellPackages.gi-dbusmenugtk3.doc
- haskellPackages.gi-ggit
- haskellPackages.gi-ggit.doc
- haskellPackages.gi-vte
- haskellPackages.gi-vte.doc
- haskellPackages.gl
- haskellPackages.gl.doc
- haskellPackages.gnome-keyring
- haskellPackages.gnome-keyring.doc
- haskellPackages.grpc-spec
- haskellPackages.grpc-spec.doc
- haskellPackages.h-raylib
- haskellPackages.h-raylib.data
- haskellPackages.h-raylib.doc
- haskellPackages.libmodbus
- haskellPackages.libmodbus.doc
- haskellPackages.miso-examples
- haskellPackages.miso-examples.doc
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-binary.doc
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-cereal.doc
- haskellPackages.mpi-hs.doc
- haskellPackages.pam
- haskellPackages.pam.doc
- haskellPackages.rtlsdr
- haskellPackages.rtlsdr.doc
- haskellPackages.sdl2-mixer
- haskellPackages.sdl2-mixer.doc
- haskellPackages.sdl2-ttf
- haskellPackages.sdl2-ttf.doc
- haskellPackages.sensei
- haskellPackages.sensei.doc
- haskellPackages.snappy-c
- haskellPackages.snappy-c.doc
- haskellPackages.sym
- haskellPackages.sym-plot
- haskellPackages.sym-plot.doc
- haskellPackages.sym.doc
- haskellPackages.vrpn
- haskellPackages.vrpn.doc
- haskellPackages.vulkan
- haskellPackages.vulkan-utils
- haskellPackages.vulkan-utils.doc
- haskellPackages.vulkan.doc
- haskellPackages.wlsunset-sni
- haskellPackages.wlsunset-sni.doc
- haskellPackages.xgboost-haskell
- haskellPackages.xgboost-haskell.doc
- libdbusmenu
- libdbusmenu-gtk3
- libgit2-glib
- libgit2-glib.dev
- libgit2-glib.devdoc
- snixembed

---

Error logs: `aarch64-darwin`

libdbusmenu-gtk2
<pre>/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:656:45: note: expanded from macro &#x27;GLIB_DEPRECATED_TYPE_IN_2_62_FOR&#x27;
  656 | #define GLIB_DEPRECATED_TYPE_IN_2_62_FOR(f) GLIB_DEPRECATED_TYPE_FOR (f)
      |                                             ^
/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1329:37: note: expanded from macro &#x27;GLIB_DEPRECATED_TYPE_FOR&#x27;
 1329 | #define GLIB_DEPRECATED_TYPE_FOR(f) G_DEPRECATED_FOR(f)
      |                                     ^
/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro &#x27;G_DEPRECATED_FOR&#x27;
 1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__(&quot;Use &#x27;&quot; #f &quot;&#x27; instead&quot;)))
      |                                            ^
2 warnings generated.
  CCLD     libdbusmenu-gtk.la
  GISCAN   DbusmenuGtk-0.4.gir
Couldn&#x27;t find include &#x27;Gtk-2.0.gir&#x27; (search path: &#x27;[&#x27;.&#x27;, &#x27;../libdbusmenu-glib&#x27;, &#x27;/nix/store/pha3ch9sniqhci73j7f840hz1x1qi6vj-vala-0.56.18/share/gir-1.0&#x27;, &#x27;/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/share/gir-1.0&#x27;, &#x27;/nix/store/f7sq726jrdbc6ik6bhhb9aa3kp7478cl-intltool-0.51.0/share/gir-1.0&#x27;, &#x27;/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/share/gir-1.0&#x27;, &#x27;/nix/store/qyym6bhvxhhxjbqhsl5xjk6w3hvcal8c-perl5.42.0-libwww-perl-6.72/share/gir-1.0&#x27;, &#x27;/nix/store/g2p7g4hycrxg7rv7nx2qrwchjdllvwrp-gobject-introspection-wrapped-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/share/gir-1.0&#x27;, &#x27;/nix/store/70mlrvqbsfkh41y2vwdqz6z5y357g2as-zlib-1.3.2-dev/share/gir-1.0&#x27;, &#x27;/nix/store/5xsgmqydvmfj1cafcv32pyf2mvm0ix89-zlib-1.3.2/share/gir-1.0&#x27;, &#x27;/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/share/gir-1.0&#x27;, &#x27;/nix/store/fgyhsnrlhsya4lpfmlhp0c6ngbn1xgl8-glib-2.86.3-bin/share/gir-1.0&#x27;, &#x27;/nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/share/gir-1.0&#x27;, &#x27;/nix/store/pha3ch9sniqhci73j7f840hz1x1qi6vj-vala-0.56.18/share/gir-1.0&#x27;, &#x27;/nix/store/g2p7g4hycrxg7rv7nx2qrwchjdllvwrp-gobject-introspection-wrapped-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/share/gir-1.0&#x27;, &#x27;/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/f9xyk7rbcwd9n5v43i3va5bjmmpg3ywa-json-glib-1.10.8-dev/share/gir-1.0&#x27;, &#x27;/nix/store/ja358mir9d047py2yjqypmkzg29nkmda-at-spi2-core-2.58.3-dev/share/gir-1.0&#x27;, &#x27;/nix/store/y59i409zrd5slp3v0qs45kx5y536z9mn-gdk-pixbuf-2.44.5-dev/share/gir-1.0&#x27;, &#x27;/nix/store/37d0y6d8nhd303g0p22qa7ip47bmwm09-pango-1.57.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/bvd3aj02r5rzwi4c19zg9lkv489hvlca-harfbuzz-12.3.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/usr/share/gir-1.0&#x27;]&#x27;)
make[3]: *** [/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gobject-introspection-1.0/Makefile.introspection:159: DbusmenuGtk-0.4.gir] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-58795-1955264391/libdbusmenu-16.04.0/libdbusmenu-gtk&#x27;
make[2]: *** [Makefile:580: all] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-58795-1955264391/libdbusmenu-16.04.0/libdbusmenu-gtk&#x27;
make[1]: *** [Makefile:486: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-58795-1955264391/libdbusmenu-16.04.0&#x27;
make: *** [Makefile:417: all] Error 2</pre>

quassel
<pre>  &quot;operator&gt;&gt;(QDataStream&amp;, QDateTime&amp;)&quot;, referenced from:
      Serializers::deserialize(QDataStream&amp;, Quassel::Features const&amp;, QVariant&amp;, Serializers::Types::VariantType) in serializers.cpp.o
      Serializers::deserialize(QDataStream&amp;, Quassel::Features const&amp;, QDateTime&amp;) in serializers.cpp.o
  &quot;_deflate&quot;, referenced from:
      Compressor::writeData() in compressor.cpp.o
  &quot;_deflateEnd&quot;, referenced from:
      Compressor::~Compressor() in compressor.cpp.o
  &quot;_deflateInit_&quot;, referenced from:
      Compressor::initStreams() in compressor.cpp.o
  &quot;_inflate&quot;, referenced from:
      Compressor::readData() in compressor.cpp.o
  &quot;_inflateEnd&quot;, referenced from:
      Compressor::~Compressor() in compressor.cpp.o
  &quot;_inflateInit_&quot;, referenced from:
      Compressor::initStreams() in compressor.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/common/CMakeFiles/quassel_common.dir/build.make:942: lib/libquassel-common.0.14.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:511: src/common/CMakeFiles/quassel_common.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

quasselClient
<pre>  &quot;operator&gt;&gt;(QDataStream&amp;, QDateTime&amp;)&quot;, referenced from:
      Serializers::deserialize(QDataStream&amp;, Quassel::Features const&amp;, QVariant&amp;, Serializers::Types::VariantType) in serializers.cpp.o
      Serializers::deserialize(QDataStream&amp;, Quassel::Features const&amp;, QDateTime&amp;) in serializers.cpp.o
  &quot;_deflate&quot;, referenced from:
      Compressor::writeData() in compressor.cpp.o
  &quot;_deflateEnd&quot;, referenced from:
      Compressor::~Compressor() in compressor.cpp.o
  &quot;_deflateInit_&quot;, referenced from:
      Compressor::initStreams() in compressor.cpp.o
  &quot;_inflate&quot;, referenced from:
      Compressor::readData() in compressor.cpp.o
  &quot;_inflateEnd&quot;, referenced from:
      Compressor::~Compressor() in compressor.cpp.o
  &quot;_inflateInit_&quot;, referenced from:
      Compressor::initStreams() in compressor.cpp.o
ld: symbol(s) not found for architecture x86_64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [src/common/CMakeFiles/quassel_common.dir/build.make:942: lib/libquassel-common.0.14.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:482: src/common/CMakeFiles/quassel_common.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
