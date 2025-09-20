From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplib: 0.19.0 -> 0.26.0
Date: Sat, 20 Sep 2025 09:48:07 +0000
Message-ID: <444229.c3314862698@nixpkgs.nixlore.dev>
In-Reply-To: <444229@nixpkgs.nixlore.dev>
References: <444229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444229#issuecomment-3314862698
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444229`
Commit: `b44a68e9b566335f17124945d615b9848fc5e649`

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
### `aarch64-linux`

  :x: 2 packages failed to build:

- descent3
- descent3-unwrapped

  :white_check_mark: 3 packages built:

- azahar
- httplib
- zeal

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- zeal

  :white_check_mark: 2 packages built:

- azahar
- httplib

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- zeal

  :white_check_mark: 2 packages built:

- azahar
- httplib

---

Error logs: `x86_64-linux`

descent3-unwrapped
<pre>      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
/build/source/bitmap/bitmain.cpp: In function &#x27;void bm_ScaleBitmapToBitmap(int, int)&#x27;:
/build/source/bitmap/bitmain.cpp:1285:13: warning: unused variable &#x27;dp&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1285 |   uint16_t *dp = bm_data(dest, 0);
      |             ^~
/build/source/bitmap/bitmain.cpp:1286:13: warning: unused variable &#x27;sp&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1286 |   uint16_t *sp = bm_data(src, 0);
      |             ^~
/build/source/bitmap/bitmain.cpp:1290:7: warning: unused variable &#x27;dmipped&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1290 |   int dmipped = bm_mipped(dest);
      |       ^~~~~~~
[ 19%] Linking CXX static library libmodule.a
[ 19%] Built target module
[ 19%] Linking CXX static library lib2dlib.a
[ 19%] Built target 2dlib
[ 19%] Linking CXX static library liblinux.a
[ 19%] Built target linux
[ 19%] Linking CXX static library libbitmap.a
[ 19%] Built target bitmap
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `aarch64-linux`

descent3-unwrapped
<pre>      |       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~
/build/source/bitmap/bitmain.cpp: In function &#x27;void bm_ScaleBitmapToBitmap(int, int)&#x27;:
/build/source/bitmap/bitmain.cpp:1285:13: warning: unused variable &#x27;dp&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1285 |   uint16_t *dp = bm_data(dest, 0);
      |             ^~
/build/source/bitmap/bitmain.cpp:1286:13: warning: unused variable &#x27;sp&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1286 |   uint16_t *sp = bm_data(src, 0);
      |             ^~
/build/source/bitmap/bitmain.cpp:1290:7: warning: unused variable &#x27;dmipped&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1290 |   int dmipped = bm_mipped(dest);
      |       ^~~~~~~
[ 19%] Linking CXX static library libmodule.a
[ 19%] Built target module
[ 19%] Linking CXX static library lib2dlib.a
[ 19%] Linking CXX static library liblinux.a
[ 19%] Built target 2dlib
[ 19%] Built target linux
[ 19%] Linking CXX static library libbitmap.a
[ 19%] Built target bitmap
make: *** [Makefile:156: all] Error 2</pre>

---

Error logs: `x86_64-darwin`

zeal
<pre>ld: warning: dylib (/nix/store/fqa0lhx2cnfc2kq869ifg4y34dh304l7-qtdeclarative-6.9.2/lib/QtQmlWorkerScript.framework/Versions/A/QtQmlWorkerScript) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/fqa0lhx2cnfc2kq869ifg4y34dh304l7-qtdeclarative-6.9.2/lib/QtQmlModels.framework/Versions/A/QtQmlModels) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/zp8z0xmnhbhvfdpb8fv9p4clz6wpmr2x-qtwebchannel-6.9.2/lib/QtWebChannel.framework/Versions/A/QtWebChannel) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/fqa0lhx2cnfc2kq869ifg4y34dh304l7-qtdeclarative-6.9.2/lib/QtQml.framework/Versions/A/QtQml) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/yrkly6hgyfyaw8kk9q247yk6ns8603nn-qtpositioning-6.9.2/lib/QtPositioning.framework/Versions/A/QtPositioning) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/mxji19agbg1pcbj9viswiqn5cbxk2c4m-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
[100%] Built target App
buildPhase completed in 3 minutes 17 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
install flags: -j2 SHELL=/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/00sb1j2vm1cdcf1vbkszc6vca7fy5zqj-zeal-0.7.2/share/gsettings-schemas/zeal-0.7.2/glib-2.0/schemas/ install
make: *** No rule to make target &#x27;install&#x27;.  Stop.</pre>

---

Error logs: `aarch64-darwin`

zeal
<pre>ld: warning: dylib (/nix/store/fn7iqppsl6z7ikbspxnjirwdz345w8mj-qtdeclarative-6.9.2/lib/QtQmlWorkerScript.framework/Versions/A/QtQmlWorkerScript) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/fn7iqppsl6z7ikbspxnjirwdz345w8mj-qtdeclarative-6.9.2/lib/QtQmlModels.framework/Versions/A/QtQmlModels) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/2bpymmkpy6d2z6k40fk49ncyj1jn84sx-qtwebchannel-6.9.2/lib/QtWebChannel.framework/Versions/A/QtWebChannel) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/fn7iqppsl6z7ikbspxnjirwdz345w8mj-qtdeclarative-6.9.2/lib/QtQml.framework/Versions/A/QtQml) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/kpnrq772sdvd67qz0f0adfpxhra6f1lq-qtpositioning-6.9.2/lib/QtPositioning.framework/Versions/A/QtPositioning) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
[100%] Built target App
buildPhase completed in 1 minutes 48 seconds
Running phase: glibPreInstallPhase
Running phase: installPhase
install flags: -j2 SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/wswmrx2sjl0lnbbay5rb4svvm5g87x4k-zeal-0.7.2/share/gsettings-schemas/zeal-0.7.2/glib-2.0/schemas/ install
make: *** No rule to make target &#x27;install&#x27;.  Stop.</pre>
