From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxGTK3{1,2,3}: fix darwin build failure; audacity: fix darwin build failure
Date: Sat, 08 Nov 2025 08:57:34 +0000
Message-ID: <459646.c3506208417@nixpkgs.nixlore.dev>
In-Reply-To: <459646@nixpkgs.nixlore.dev>
References: <459646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459646#issuecomment-3506208417
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459646`
Commit: `8e2bf83caa9131c881aaefcfb6ee90ba3d57e10f`

---
### `x86_64-darwin`

  :x: 25 packages failed to build:

- audacity
- beam26Packages.livebook
- beam27Packages.livebook
- cubicsdr
- golly
- grass
- lenmus
- next-ls
- odamex
- opencpn
- perl538Packages.Wx
- perl538Packages.Wx.devdoc
- perl538Packages.WxGLCanvas
- perl538Packages.WxGLCanvas.devdoc
- perlPackages.Wx (perl540Packages.Wx)
- perlPackages.Wx.devdoc (perl540Packages.Wx.devdoc)
- perlPackages.WxGLCanvas (perl540Packages.WxGLCanvas)
- perlPackages.WxGLCanvas.devdoc (perl540Packages.WxGLCanvas.devdoc)
- pinchflat
- printrun
- printrun.dist
- saga
- spek
- survex
- wxc

  :white_check_mark: 119 packages built:

- aegisub
- asn1editor
- asn1editor.dist
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- elixir_1_15 (beam26Packages.elixir_1_15)
- elixir_1_16 (beam26Packages.elixir_1_16)
- beam26Packages.elixir_1_17
- beam26Packages.elixir_1_19
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- beam27Packages.elixir_1_19
- beam27Packages.elvis-erlang
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe)
- beam27Packages.pc
- beam27Packages.rebar
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- bossa
- bossa-arduino
- chirp
- chirp.dist
- codeblocks
- codeblocksFull
- comical
- diff-pdf
- espanso (espanso-wayland)
- far2l
- freedv
- gambit-project
- gleam
- gnudatalanguage
- grandorgue
- inkscape-extensions.inkstitch
- lexical
- mavproxy
- mavproxy.dist
- mediainfo-gui
- meerk40t
- meerk40t.dist
- mercury
- mix2nix
- mmex
- mobilizon
- mymcplus
- mymcplus.dist
- perl538Packages.AlienWxWidgets
- perl538Packages.AlienWxWidgets.devdoc
- perlPackages.AlienWxWidgets (perl540Packages.AlienWxWidgets)
- perlPackages.AlienWxWidgets.devdoc (perl540Packages.AlienWxWidgets.devdoc)
- plausible
- pleroma
- protoc-gen-elixir
- pwsafe
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.wxpython
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.wxpython
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- rapidsvn
- rehex
- sound-of-sorting
- spatialite-gui
- tenacity
- timeline
- treesheets
- tsung
- ucblogo
- ut1999
- wxGTK31
- wxGTK32
- wxSVG
- wxformbuilder
- wxhexeditor
- wxsqlite3
- wxsqliteplus
- wxwidgets_3_3
- xchm
- xmlcopyeditor
- yt-dlg
- yt-dlg.dist

---
### `aarch64-darwin`

  :x: 31 packages failed to build:

- audacity
- beam26Packages.ex_doc
- beam27Packages.livebook
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- cubicsdr
- golly
- grass
- lenmus
- lexical
- mix2nix
- next-ls
- odamex
- opencpn
- perl538Packages.Wx
- perl538Packages.Wx.devdoc
- perl538Packages.WxGLCanvas
- perl538Packages.WxGLCanvas.devdoc
- perlPackages.Wx (perl540Packages.Wx)
- perlPackages.Wx.devdoc (perl540Packages.Wx.devdoc)
- perlPackages.WxGLCanvas (perl540Packages.WxGLCanvas)
- perlPackages.WxGLCanvas.devdoc (perl540Packages.WxGLCanvas.devdoc)
- pinchflat
- printrun
- printrun.dist
- protoc-gen-elixir
- saga
- spek
- survex
- wxc

  :white_check_mark: 113 packages built:

- aegisub
- asn1editor
- asn1editor.dist
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- elixir_1_15 (beam26Packages.elixir_1_15)
- elixir_1_16 (beam26Packages.elixir_1_16)
- beam26Packages.elixir_1_17
- beam26Packages.elixir_1_19
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlfmt
- beam26Packages.hex
- beam26Packages.lfe
- beam26Packages.livebook
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- beam27Packages.elixir_1_19
- beam27Packages.elvis-erlang
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe)
- beam27Packages.pc
- beam27Packages.rebar
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- bossa
- bossa-arduino
- chirp
- chirp.dist
- codeblocks
- codeblocksFull
- comical
- diff-pdf
- espanso (espanso-wayland)
- far2l
- freedv
- gambit-project
- gleam
- gnudatalanguage
- grandorgue
- inkscape-extensions.inkstitch
- mavproxy
- mavproxy.dist
- mediainfo-gui
- meerk40t
- meerk40t.dist
- mercury
- mmex
- mobilizon
- mymcplus
- mymcplus.dist
- perl538Packages.AlienWxWidgets
- perl538Packages.AlienWxWidgets.devdoc
- perlPackages.AlienWxWidgets (perl540Packages.AlienWxWidgets)
- perlPackages.AlienWxWidgets.devdoc (perl540Packages.AlienWxWidgets.devdoc)
- plausible
- pleroma
- pwsafe
- python312Packages.humblewx
- python312Packages.humblewx.dist
- python312Packages.wxpython
- python313Packages.humblewx
- python313Packages.humblewx.dist
- python313Packages.wxpython
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- rapidsvn
- rehex
- sound-of-sorting
- spatialite-gui
- tenacity
- timeline
- treesheets
- tsung
- ucblogo
- ut1999
- wxGTK31
- wxGTK32
- wxSVG
- wxformbuilder
- wxhexeditor
- wxsqlite3
- wxsqliteplus
- wxwidgets_3_3
- xchm
- xmlcopyeditor
- yt-dlg
- yt-dlg.dist

---

Error logs: `x86_64-darwin`

audacity
<pre>ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_baseu-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_osx_cocoau_html-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_osx_cocoau_core-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_osx_cocoau_qa-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_baseu_xml-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/khnkmgsw9vngi0s2rlar9i99lgp2i1im-zlib-1.3.1/lib/libz.dylib) was built for newer macOS version (14.0) than being linked (10.9)
ld: warning: dylib (/nix/store/ydxlg8yncxgd79ynf5qaq94sil03v7iz-portaudio-190700_20210406/lib/libportaudio.dylib) was built for newer macOS version (14.0) than being linked (10.9)
ld: warning: dylib (/nix/store/x3880309l7zbwvx7cby1scj4gzmv866g-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_baseu_net-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_baseu-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_osx_cocoau_core-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_osx_cocoau_html-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_osx_cocoau_qa-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_baseu_xml-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/libwx_baseu_net-3.2.dylib) was built for newer macOS version (10.12) than being linked (10.9)
ld: warning: dylib (/nix/store/x3880309l7zbwvx7cby1scj4gzmv866g-gettext-0.25.1/lib/libintl.dylib) was built for newer macOS version (14.0) than being linked (10.9)
ld: warning: dylib (/nix/store/khnkmgsw9vngi0s2rlar9i99lgp2i1im-zlib-1.3.1/lib/libz.dylib) was built for newer macOS version (14.0) than being linked (10.9)
[ 54%] Built target lib-numeric-formats
[ 54%] Built target lib-menus
make: *** [Makefile:156: all] Error 2</pre>

beam26Packages.livebook
<pre>copying path &#x27;/nix/store/736vdnsa613l1crmnxrmbcjhgkwacrc8-bbe-0.2.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/5jyjwcpzsc87fg284wnfwmcinwn3csry-ripgrep-15.1.0&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/qadkablln1zq8nsh62rbr5appafvzx4h-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

beam27Packages.livebook
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/qadkablln1zq8nsh62rbr5appafvzx4h-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

golly
<pre>   68 |         sprintf(msg, &quot;%s error: bad rgb value (%d,%d,%d)&quot;, cmd, r, g, b);   \
      |         ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
13 warnings generated.
c++ -DVERSION=5.0 -DGOLLYDIR=&quot;/nix/store/f7922mqdxm8m1zb3f286nh2lyk18vlz5-golly-5.0/share/golly&quot; -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES -I../gollybase -O3 -Wall -Wno-non-virtual-dtor -fno-strict-aliasing  -DENABLE_SOUND `/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/bin/wx-config --cxxflags` -I../lua -I../sound -I`python3 -c &quot;import distutils.sysconfig as s; print(s.get_python_inc())&quot;` -c -o ObjGTK/wxpython.o wxpython.cpp
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import distutils.sysconfig as s; print(s.get_python_inc())
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;distutils&#x27;
wxpython.cpp:81:14: fatal error: &#x27;Python.h&#x27; file not found
   81 |     #include &lt;Python.h&gt;
      |              ^~~~~~~~~~
1 error generated.
make: *** [makefile-gtk:237: ObjGTK/wxpython.o] Error 1</pre>

lenmus
<pre>/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
/nix/var/nix/builds/nix-28785-572337173/source/lomse/trunk/src/render/lomse_font_freetype.cpp:865:13: warning: &#x27;sprintf&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Wdeprecated-declarations]
  865 |             sprintf(buf, &quot;,%08X%08X%08X%08X%08X%08X&quot;,
      |             ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
3 warnings and 1 error generated.
make[2]: *** [CMakeFiles/lenmus.dir/build.make:3313: CMakeFiles/lenmus.dir/lomse/trunk/src/render/lomse_font_freetype.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:155: CMakeFiles/lenmus.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

next-ls
<pre>copying path &#x27;/nix/store/218w9qjikm4wd3zrl7pmirjhp1zgld0c-source&#x27; from &#x27;https://cache.nixos.org&#x27;...
copying path &#x27;/nix/store/n70v9icpb0ma1bz1fz9f4k9xyjr7y9l4-next-ls-deps-0.23.2&#x27; from &#x27;https://cache.nixos.org&#x27;...
Running phase: unpackPhase
unpacking source archive /nix/store/218w9qjikm4wd3zrl7pmirjhp1zgld0c-source
source root is source
Running phase: patchPhase
Running phase: configurePhase
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

odamex
<pre>make[2]: *** Waiting for unfinished jobs....
/nix/var/nix/builds/nix-71747-1862499115/odamex-src-0.9.5/common/m_argv.cpp:487:26: warning: performing pointer subtraction with a null pointer may have undefined behavior [-Wnull-pointer-subtraction]
  487 |         return (long)(buffplace - (char *)0);
      |                                 ^ ~~~~~~~~~
[ 44%] Linking CXX executable odalaunch.app/Contents/MacOS/odalaunch
/nix/var/nix/builds/nix-71747-1862499115/odamex-src-0.9.5/common/m_cheat.cpp:239:5: warning: &#x27;sprintf&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Wdeprecated-declarations]
  239 |                                 sprintf (msgbuild, &quot;%d Monster%s Killed&quot;, killcount, killcount==1 ? &quot;&quot; : &quot;s&quot;);
      |                                 ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:276: server/CMakeFiles/odasrv.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 44%] Built target odalaunch
make: *** [Makefile:111: all] Error 2</pre>

opencpn
<pre>[ 78%] Building CXX object CMakeFiles/OpenCPN.dir/gui/src/iENCToolbar.cpp.o
/nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/clang++ -DHAVE_WEBVIEW -DIXWEBSOCKET_USE_OPEN_SSL -DIXWEBSOCKET_USE_TLS -DIXWEBSOCKET_USE_ZLIB -DOpenCPN_EXPORTS -DRAPIDJSON_HAS_STDSTRING=1 -DTIXML_USE_STL -DWXUSINGDLL -D_FILE_OFFSET_BITS=64 -D__OCPN_USE_GLEW__ -D__WXMAC__ -D__WXOSX_COCOA__ -D__WXOSX__ -DocpnUSE_GL -DocpnUSE_GLSL -DocpnUSE_SVG -DocpnUSE_wxBitmapBundle -DwxUSE_WEBVIEW=1 -I/nix/var/nix/builds/nix-75572-584663744/source/build/include -I/nix/var/nix/builds/nix-75572-584663744/source/gui/include/gui -I/nix/var/nix/builds/nix-75572-584663744/source/include -I/nix/var/nix/builds/nix-75572-584663744/source/resources -I/nix/var/nix/builds/nix-75572-584663744/source/gui/src/mbtiles -I/nix/var/nix/builds/nix-75572-584663744/source/gui/src/s57/include -F/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -I/usr/X11/include -I/usr/X11/include/GL -I/nix/var/nix/builds/nix-75572-584663744/source/buildosx/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/ssl_sha1/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/SQLiteCpp/include -I/nix/var/nix/builds/nix-75572-584663744/source/build/b2681f8/lib/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gdal/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gdal/include/gdal -I/nix/var/nix/builds/nix-75572-584663744/source/build/libdnet-src/installed/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/libdnet/_DNET_IF -I/nix/var/nix/builds/nix-75572-584663744/source/build/libdnet-src/installed/include/dnet -I/nix/var/nix/builds/nix-75572-584663744/source/libs/serial/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/std_filesystem/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/libtess2/Include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/tinyxml/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/manual/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/s57-charts/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/iso8211/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gui/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/garmin/jeeps -I/nix/var/nix/builds/nix-75572-584663744/source/libs/texcmp/squish -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mipmap/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/lz4/src -I/nix/var/nix/builds/nix-75572-584663744/source/model/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/sqlite/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxcurl/include -I/nix/store/9qxpx0cwdh4465jc4h2an7mnn75mc4ga-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/var/nix/builds/nix-75572-584663744/source/libs/observable/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/IXWebSocket -I/nix/var/nix/builds/nix-75572-584663744/source/libs/geoprim/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mdns/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mdns/mdns-1.4.3 -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mongoose/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/N2KParser/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/nmea0183/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/pugixml -I/nix/var/nix/builds/nix-75572-584663744/source/libs/s52plib/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/sound/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxJSON/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxservdisc -I/nix/var/nix/builds/nix-75572-584663744/source/libs/picosha2 -isystem /nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/wx/include/osx_cocoa-unicode-3.2 -isystem /nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2 -O2 -stdlib=libc++ -arch x86_64 -O3 -stdlib=libc++ -arch x86_64 -std=gnu++17 -arch x86_64 -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wall -Wno-unused -fexceptions -Wno-overloaded-virtual -fno-strict-aliasing -Wno-deprecated -Wno-deprecated-declarations -Wno-unknown-pragmas -Wno-unknown-warning-option -D_WCHAR_H_CPLUSPLUS_98_CONFORMANCE_ -Werror -MD -MT CMakeFiles/OpenCPN.dir/gui/src/iENCToolbar.cpp.o -MF CMakeFiles/OpenCPN.dir/gui/src/iENCToolbar.cpp.o.d -o CMakeFiles/OpenCPN.dir/gui/src/iENCToolbar.cpp.o -c /nix/var/nix/builds/nix-75572-584663744/source/gui/src/iENCToolbar.cpp
[ 79%] Building CXX object CMakeFiles/OpenCPN.dir/gui/src/kml.cpp.o
/nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/clang++ -DHAVE_WEBVIEW -DIXWEBSOCKET_USE_OPEN_SSL -DIXWEBSOCKET_USE_TLS -DIXWEBSOCKET_USE_ZLIB -DOpenCPN_EXPORTS -DRAPIDJSON_HAS_STDSTRING=1 -DTIXML_USE_STL -DWXUSINGDLL -D_FILE_OFFSET_BITS=64 -D__OCPN_USE_GLEW__ -D__WXMAC__ -D__WXOSX_COCOA__ -D__WXOSX__ -DocpnUSE_GL -DocpnUSE_GLSL -DocpnUSE_SVG -DocpnUSE_wxBitmapBundle -DwxUSE_WEBVIEW=1 -I/nix/var/nix/builds/nix-75572-584663744/source/build/include -I/nix/var/nix/builds/nix-75572-584663744/source/gui/include/gui -I/nix/var/nix/builds/nix-75572-584663744/source/include -I/nix/var/nix/builds/nix-75572-584663744/source/resources -I/nix/var/nix/builds/nix-75572-584663744/source/gui/src/mbtiles -I/nix/var/nix/builds/nix-75572-584663744/source/gui/src/s57/include -F/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -I/usr/X11/include -I/usr/X11/include/GL -I/nix/var/nix/builds/nix-75572-584663744/source/buildosx/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/ssl_sha1/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/SQLiteCpp/include -I/nix/var/nix/builds/nix-75572-584663744/source/build/b2681f8/lib/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gdal/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gdal/include/gdal -I/nix/var/nix/builds/nix-75572-584663744/source/build/libdnet-src/installed/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/libdnet/_DNET_IF -I/nix/var/nix/builds/nix-75572-584663744/source/build/libdnet-src/installed/include/dnet -I/nix/var/nix/builds/nix-75572-584663744/source/libs/serial/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/std_filesystem/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/libtess2/Include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/tinyxml/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/manual/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/s57-charts/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/iso8211/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gui/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/garmin/jeeps -I/nix/var/nix/builds/nix-75572-584663744/source/libs/texcmp/squish -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mipmap/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/lz4/src -I/nix/var/nix/builds/nix-75572-584663744/source/model/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/sqlite/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxcurl/include -I/nix/store/9qxpx0cwdh4465jc4h2an7mnn75mc4ga-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/var/nix/builds/nix-75572-584663744/source/libs/observable/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/IXWebSocket -I/nix/var/nix/builds/nix-75572-584663744/source/libs/geoprim/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mdns/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mdns/mdns-1.4.3 -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mongoose/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/N2KParser/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/nmea0183/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/pugixml -I/nix/var/nix/builds/nix-75572-584663744/source/libs/s52plib/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/sound/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxJSON/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxservdisc -I/nix/var/nix/builds/nix-75572-584663744/source/libs/picosha2 -isystem /nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/wx/include/osx_cocoa-unicode-3.2 -isystem /nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2 -O2 -stdlib=libc++ -arch x86_64 -O3 -stdlib=libc++ -arch x86_64 -std=gnu++17 -arch x86_64 -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wall -Wno-unused -fexceptions -Wno-overloaded-virtual -fno-strict-aliasing -Wno-deprecated -Wno-deprecated-declarations -Wno-unknown-pragmas -Wno-unknown-warning-option -D_WCHAR_H_CPLUSPLUS_98_CONFORMANCE_ -Werror -MD -MT CMakeFiles/OpenCPN.dir/gui/src/kml.cpp.o -MF CMakeFiles/OpenCPN.dir/gui/src/kml.cpp.o.d -o CMakeFiles/OpenCPN.dir/gui/src/kml.cpp.o -c /nix/var/nix/builds/nix-75572-584663744/source/gui/src/kml.cpp
[ 79%] Building CXX object CMakeFiles/OpenCPN.dir/gui/src/Layer.cpp.o
/nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/clang++ -DHAVE_WEBVIEW -DIXWEBSOCKET_USE_OPEN_SSL -DIXWEBSOCKET_USE_TLS -DIXWEBSOCKET_USE_ZLIB -DOpenCPN_EXPORTS -DRAPIDJSON_HAS_STDSTRING=1 -DTIXML_USE_STL -DWXUSINGDLL -D_FILE_OFFSET_BITS=64 -D__OCPN_USE_GLEW__ -D__WXMAC__ -D__WXOSX_COCOA__ -D__WXOSX__ -DocpnUSE_GL -DocpnUSE_GLSL -DocpnUSE_SVG -DocpnUSE_wxBitmapBundle -DwxUSE_WEBVIEW=1 -I/nix/var/nix/builds/nix-75572-584663744/source/build/include -I/nix/var/nix/builds/nix-75572-584663744/source/gui/include/gui -I/nix/var/nix/builds/nix-75572-584663744/source/include -I/nix/var/nix/builds/nix-75572-584663744/source/resources -I/nix/var/nix/builds/nix-75572-584663744/source/gui/src/mbtiles -I/nix/var/nix/builds/nix-75572-584663744/source/gui/src/s57/include -F/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks -I/usr/X11/include -I/usr/X11/include/GL -I/nix/var/nix/builds/nix-75572-584663744/source/buildosx/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/ssl_sha1/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/SQLiteCpp/include -I/nix/var/nix/builds/nix-75572-584663744/source/build/b2681f8/lib/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gdal/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gdal/include/gdal -I/nix/var/nix/builds/nix-75572-584663744/source/build/libdnet-src/installed/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/libdnet/_DNET_IF -I/nix/var/nix/builds/nix-75572-584663744/source/build/libdnet-src/installed/include/dnet -I/nix/var/nix/builds/nix-75572-584663744/source/libs/serial/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/std_filesystem/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/libtess2/Include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/tinyxml/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/manual/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/s57-charts/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/iso8211/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/gui/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/garmin/jeeps -I/nix/var/nix/builds/nix-75572-584663744/source/libs/texcmp/squish -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mipmap/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/lz4/src -I/nix/var/nix/builds/nix-75572-584663744/source/model/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/sqlite/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxcurl/include -I/nix/store/9qxpx0cwdh4465jc4h2an7mnn75mc4ga-libusb-1.0.29-dev/include/libusb-1.0 -I/nix/var/nix/builds/nix-75572-584663744/source/libs/observable/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/IXWebSocket -I/nix/var/nix/builds/nix-75572-584663744/source/libs/geoprim/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mdns/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mdns/mdns-1.4.3 -I/nix/var/nix/builds/nix-75572-584663744/source/libs/mongoose/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/N2KParser/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/nmea0183/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/pugixml -I/nix/var/nix/builds/nix-75572-584663744/source/libs/s52plib/src -I/nix/var/nix/builds/nix-75572-584663744/source/libs/sound/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxJSON/include -I/nix/var/nix/builds/nix-75572-584663744/source/libs/wxservdisc -I/nix/var/nix/builds/nix-75572-584663744/source/libs/picosha2 -isystem /nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/lib/wx/include/osx_cocoa-unicode-3.2 -isystem /nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2 -O2 -stdlib=libc++ -arch x86_64 -O3 -stdlib=libc++ -arch x86_64 -std=gnu++17 -arch x86_64 -isysroot /nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -mmacosx-version-min=14.0 -Wall -Wno-unused -fexceptions -Wno-overloaded-virtual -fno-strict-aliasing -Wno-deprecated -Wno-deprecated-declarations -Wno-unknown-pragmas -Wno-unknown-warning-option -D_WCHAR_H_CPLUSPLUS_98_CONFORMANCE_ -Werror -MD -MT CMakeFiles/OpenCPN.dir/gui/src/Layer.cpp.o -MF CMakeFiles/OpenCPN.dir/gui/src/Layer.cpp.o.d -o CMakeFiles/OpenCPN.dir/gui/src/Layer.cpp.o -c /nix/var/nix/builds/nix-75572-584663744/source/gui/src/Layer.cpp
/nix/var/nix/builds/nix-75572-584663744/source/gui/src/IDX_entry.cpp:32:33: error: first argument in call to &#x27;memset&#x27; is a pointer to non-trivially copyable type &#x27;IDX_entry&#x27; [-Werror,-Wnontrivial-memcall]
   32 | IDX_entry::IDX_entry() { memset(this, 0, sizeof(IDX_entry)); }
      |                                 ^
/nix/var/nix/builds/nix-75572-584663744/source/gui/src/IDX_entry.cpp:32:33: note: explicitly cast the pointer to silence this warning
   32 | IDX_entry::IDX_entry() { memset(this, 0, sizeof(IDX_entry)); }
      |                                 ^
      |                                 (void*)
1 error generated.
make[2]: *** [CMakeFiles/OpenCPN.dir/build.make:2876: CMakeFiles/OpenCPN.dir/gui/src/IDX_entry.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-75572-584663744/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:1241: CMakeFiles/OpenCPN.dir/all] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-75572-584663744/source/build&#x27;
make: *** [Makefile:159: all] Error 2</pre>

perl538Packages.Wx
<pre>  367 | class wxCharBuffer : public wxCharTypeBuffer&lt;char&gt;
      |                                             ^
      |                                             ;
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/buffer.h:384:1: error: unknown type name &#x27;class&#x27;
  384 | class wxWCharBuffer : public wxCharTypeBuffer&lt;wchar_t&gt;
      | ^
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/buffer.h:384:21: error: expected &#x27;;&#x27; after top level declarator
  384 | class wxWCharBuffer : public wxCharTypeBuffer&lt;wchar_t&gt;
      |                     ^
      |                     ;
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/buffer.h:384:23: error: unknown type name &#x27;public&#x27;
  384 | class wxWCharBuffer : public wxCharTypeBuffer&lt;wchar_t&gt;
      |                       ^
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/buffer.h:384:46: error: expected &#x27;;&#x27; after top level declarator
  384 | class wxWCharBuffer : public wxCharTypeBuffer&lt;wchar_t&gt;
      |                                              ^
      |                                              ;
fatal error: too many errors emitted, stopping now [-ferror-limit=]
20 errors generated.
make: *** [Makefile:453: Wx.o] Error 1</pre>

spek
<pre>/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/event.h:4794:54: note: expanded from macro &#x27;DECLARE_EVENT_TABLE_ENTRY&#x27;
 4794 |     wxDECLARE_EVENT_TABLE_ENTRY(type, winid, idLast, fn, obj)
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/event.h:87:73: note: expanded from macro &#x27;wxDECLARE_EVENT_TABLE_ENTRY&#x27;
   87 |     wxEventTableEntry(type, winid, idLast, wxNewEventTableFunctor(type, fn), obj)
      |                                                                         ^~
1 warning generated.
  CXX      spek-spek-window.o
  CXX      spek-spek.o
  CXX      libspek_a-spek-audio.o
  CXX      libspek_a-spek-fft.o
spek-fft.cc:5:10: fatal error: &#x27;libavcodec/avfft.h&#x27; file not found
    5 | #include &lt;libavcodec/avfft.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:623: libspek_a-spek-fft.o] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-14510-3396922596/source/src&#x27;
make[1]: *** [Makefile:487: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-14510-3396922596/source&#x27;
make: *** [Makefile:413: all] Error 2</pre>

wxc
<pre>  696 |         #define wxDEPRECATED_MSG(msg) __attribute__((deprecated(msg)))
      |                                                      ^
2 warnings generated.
[ 55%] Building CXX object CMakeFiles/wxc.dir/src/cpp/eljprintdlg.cpp.o
[ 56%] Building CXX object CMakeFiles/wxc.dir/src/cpp/eljprinting.cpp.o
/nix/var/nix/builds/nix-20328-974971865/source/wxc/src/cpp/eljprinting.cpp:327:20: error: allocating an object of abstract class type &#x27;wxPostScriptPrintNativeData&#x27;
  327 |         return (void*)new wxPostScriptPrintNativeData();
      |                           ^
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/prntbase.h:169:18: note: unimplemented pure virtual method &#x27;TransferFrom&#x27; in &#x27;wxPostScriptPrintNativeData&#x27;
  169 |     virtual void TransferFrom( const wxPageSetupDialogData * ) = 0;
      |                  ^
/nix/store/ddsb2bykygn32wp1pwf8jmxggqaki7az-wxwidgets-3.2.8.1/include/wx-3.2/wx/prntbase.h:170:18: note: unimplemented pure virtual method &#x27;TransferTo&#x27; in &#x27;wxPostScriptPrintNativeData&#x27;
  170 |     virtual void TransferTo( wxPageSetupDialogData * ) = 0;
      |                  ^
1 error generated.
[ 57%] Building CXX object CMakeFiles/wxc.dir/src/cpp/eljprocess.cpp.o
make[2]: *** [CMakeFiles/wxc.dir/build.make:961: CMakeFiles/wxc.dir/src/cpp/eljprinting.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/wxc.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>

---
WARNING: Some logs were not included in this report: there were too many.
