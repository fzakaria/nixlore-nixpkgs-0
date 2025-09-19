From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.19.0 -> 0.26.0
Date: Fri, 19 Sep 2025 12:48:13 +0000
Message-ID: <444229.c3312072961@nixpkgs.nixlore.dev>
In-Reply-To: <444229@nixpkgs.nixlore.dev>
References: <444229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444229#issuecomment-3312072961
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444229`
Commit: [`23a7004e43df0c4075ec3f0f0df687494c365701`](https://github.com/NixOS/nixpkgs/commit/23a7004e43df0c4075ec3f0f0df687494c365701) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23a7004e43df0c4075ec3f0f0df687494c365701..pull/444229/head))
Merge: [`1868d3e2f52e42ba64acccc7f0d62fe93defb8f1`](https://github.com/NixOS/nixpkgs/commit/1868d3e2f52e42ba64acccc7f0d62fe93defb8f1)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17857431923

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- descent3
- descent3-unwrapped

  :white_check_mark: 3 packages built:

- azahar
- httplib
- zeal

---

Error logs: `x86_64-linux`

descent3-unwrapped
<pre>[ 16%] Building CXX object bitmap/CMakeFiles/bitmap.dir/lightmap.cpp.o
/build/source/bitmap/iff.cpp: In function &#x27;int bm_iff_read_animbrush(const char*, int*)&#x27;:
/build/source/bitmap/iff.cpp:552:16: warning: variable &#x27;form_len&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  552 |   int32_t sig, form_len;
      |                ^~~~~~~~
[ 16%] Building CXX object bitmap/CMakeFiles/bitmap.dir/pcx.cpp.o
[ 16%] Building CXX object bitmap/CMakeFiles/bitmap.dir/tga.cpp.o
[ 16%] Linking CXX static library lib2dlib.a
[ 16%] Built target 2dlib
/build/source/bitmap/tga.cpp: In function &#x27;int bm_tga_alloc_file(CFILE*, char*, int)&#x27;:
/build/source/bitmap/tga.cpp:329:16: warning: variable &#x27;data8bit&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  329 |   int i, t, n, data8bit = 0, savepos = 0;
      |                ^~~~~~~~
/build/source/bitmap/tga.cpp: In function &#x27;int bm_page_in_file(int)&#x27;:
/build/source/bitmap/tga.cpp:541:10: warning: variable &#x27;data8bit&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  541 |   int i, data8bit = 0, savepos = 0;
      |          ^~~~~~~~
[ 16%] Linking CXX static library libbitmap.a
[ 16%] Built target bitmap
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- descent3
- descent3-unwrapped

  :white_check_mark: 3 packages built:

- azahar
- httplib
- zeal

---

Error logs: `aarch64-linux`

descent3-unwrapped
<pre>/build/source/ui/UIListBox.cpp:358:31: warning: &#x27;old_r2v&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
  358 |             m_Real2Virt[cidx] = old_r2v;
      |             ~~~~~~~~~~~~~~~~~~^~~~~~~~~
/build/source/ui/UIListBox.cpp:314:11: note: &#x27;old_r2v&#x27; was declared here
  314 |       int old_r2v;
      |           ^~~~~~~
[ 16%] Building CXX object 2dlib/CMakeFiles/2dlib.dir/viewport.cpp.o
[ 16%] Building CXX object ui/CMakeFiles/ui.dir/UISlider.cpp.o
[ 16%] Building CXX object ui/CMakeFiles/ui.dir/UIStatic.cpp.o
[ 16%] Building CXX object ui/CMakeFiles/ui.dir/UISystem.cpp.o
[ 16%] Linking CXX static library lib2dlib.a
[ 16%] Built target 2dlib
[ 17%] Building CXX object ui/CMakeFiles/ui.dir/UIWindow.cpp.o
/build/source/ui/UISystem.cpp: In function &#x27;void ui_RemoveWindow(UIWindow*)&#x27;:
/build/source/ui/UISystem.cpp:388:8: warning: variable &#x27;found_wnd&#x27; set but not used [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable-Wunused-but-set-variable8;;]
  388 |   bool found_wnd = false;
      |        ^~~~~~~~~
[ 17%] Linking CXX static library libui.a
[ 17%] Built target ui
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zeal

  :white_check_mark: 2 packages built:

- azahar
- httplib

---

Error logs: `x86_64-darwin`

zeal
<pre>ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/zp8z0xmnhbhvfdpb8fv9p4clz6wpmr2x-qtwebchannel-6.9.2/lib/QtWebChannel.framework/Versions/A/QtWebChannel) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/fqa0lhx2cnfc2kq869ifg4y34dh304l7-qtdeclarative-6.9.2/lib/QtQml.framework/Versions/A/QtQml) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/yrkly6hgyfyaw8kk9q247yk6ns8603nn-qtpositioning-6.9.2/lib/QtPositioning.framework/Versions/A/QtPositioning) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
[100%] Built target App
buildPhase completed in 3 minutes 28 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/00sb1j2vm1cdcf1vbkszc6vca7fy5zqj-zeal-0.7.2/share/gsettings-schemas/zeal-0.7.2/glib-2.0/schemas/ install
make: *** No rule to make target &#x27;install&#x27;.  Stop.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- zeal

  :white_check_mark: 2 packages built:

- azahar
- httplib

---

Error logs: `aarch64-darwin`

zeal
<pre>ld: warning: dylib (/nix/store/fn7iqppsl6z7ikbspxnjirwdz345w8mj-qtdeclarative-6.9.2/lib/QtQml.framework/Versions/A/QtQml) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/2bpymmkpy6d2z6k40fk49ncyj1jn84sx-qtwebchannel-6.9.2/lib/QtWebChannel.framework/Versions/A/QtWebChannel) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/kpnrq772sdvd67qz0f0adfpxhra6f1lq-qtpositioning-6.9.2/lib/QtPositioning.framework/Versions/A/QtPositioning) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
[100%] Built target App
buildPhase completed in 1 minutes 40 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/wswmrx2sjl0lnbbay5rb4svvm5g87x4k-zeal-0.7.2/share/gsettings-schemas/zeal-0.7.2/glib-2.0/schemas/ install
make: *** No rule to make target &#x27;install&#x27;.  Stop.</pre>
