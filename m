From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] traverso: 0.49.6 -> 0-unstable-2024-09-28
Date: Mon, 20 Oct 2025 19:43:16 +0000
Message-ID: <453897.c3423484522@nixpkgs.nixlore.dev>
In-Reply-To: <453897@nixpkgs.nixlore.dev>
References: <453897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453897#issuecomment-3423484522
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453897`
Commit: [`12c58f951f987e96b764da261608953792b32350`](https://github.com/NixOS/nixpkgs/commit/12c58f951f987e96b764da261608953792b32350) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12c58f951f987e96b764da261608953792b32350..pull/453897/head))
Merge: [`36c8e89884f9203d310ef5af95e9b3cc1e944d24`](https://github.com/NixOS/nixpkgs/commit/36c8e89884f9203d310ef5af95e9b3cc1e944d24)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/18662487830

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- traverso

---
### `aarch64-linux`

  :x: 1 package failed to build:

- traverso

---

Error logs: `aarch64-linux`

traverso
<pre>cd /build/traverso-f347176/build/src/audiofileio &amp;&amp; /nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/g++ -DALSA_SUPPORT -DHAVE_SYS_STAT_H -DHAVE_SYS_VFS_H -DJACK_SUPPORT -DPORTAUDIO_SUPPORT -DPULSEAUDIO_SUPPORT -DSSE_OPTIMIZATIONS -DSTATIC_BUILD -DUSE_DEBUGGER -DUSE_MLOCK -DUSE_XMMINTRIN -I/build/traverso-f347176/build/src/audiofileio -I/build/traverso-f347176/src/audiofileio -I/build/traverso-f347176/build/src/audiofileio/traversoaudiofileio_autogen/include -I/build/traverso-f347176/src/common -I/nix/store/v57qliwajr3ba84slaf40shxv8yxqr2n-qtbase-6.9.2/include/QtWidgets -I/nix/store/v57qliwajr3ba84slaf40shxv8yxqr2n-qtbase-6.9.2/include/QtCore -I/nix/store/v57qliwajr3ba84slaf40shxv8yxqr2n-qtbase-6.9.2/include/QtGui -I/nix/store/v57qliwajr3ba84slaf40shxv8yxqr2n-qtbase-6.9.2/include/QtDBus -I/nix/store/v57qliwajr3ba84slaf40shxv8yxqr2n-qtbase-6.9.2/include/QtXml -I/build/traverso-f347176/src/audiofileio/decode -I/build/traverso-f347176/src/audiofileio/encode -I/build/traverso-f347176/src/core -fPIC -O2 -Wall -Wno-unused-local-typedefs     -msse -mfpmath=sse -std=gnu++17 -MD -MT src/audiofileio/CMakeFiles/traversoaudiofileio.dir/traversoaudiofileio_autogen/mocs_compilation.cpp.o -MF CMakeFiles/traversoaudiofileio.dir/traversoaudiofileio_autogen/mocs_compilation.cpp.o.d -o CMakeFiles/traversoaudiofileio.dir/traversoaudiofileio_autogen/mocs_compilation.cpp.o -c /build/traverso-f347176/build/src/audiofileio/traversoaudiofileio_autogen/mocs_compilation.cpp
g++: error: unrecognized command-line option &#x27;-msse&#x27;
g++: error: unrecognized command-line option &#x27;-mfpmath=sse&#x27;
make[2]: *** [src/audiofileio/CMakeFiles/traversoaudiofileio.dir/build.make:88: src/audiofileio/CMakeFiles/traversoaudiofileio.dir/traversoaudiofileio_autogen/mocs_compilation.cpp.o] Error 1
make[2]: Leaving directory &#x27;/build/traverso-f347176/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:454: src/audiofileio/CMakeFiles/traversoaudiofileio.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
cd /build/traverso-f347176/build/src/engine &amp;&amp; /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/bin/cmake -E touch /build/traverso-f347176/build/src/engine/traversoaudiobackend_autogen/timestamp
make[2]: Leaving directory &#x27;/build/traverso-f347176/build&#x27;
[  3%] Built target traversoaudiobackend_autogen
AutoUic: /build/traverso-f347176/src/sheetcanvas/dialogs/TTrackManagerDialog.ui: Warning: The name &#x27;groupBox&#x27; (QGroupBox) is already in use, defaulting to &#x27;groupBox1&#x27;.
/build/traverso-f347176/src/sheetcanvas/dialogs/TTrackManagerDialog.ui: Warning: The name &#x27;groupBox&#x27; (QGroupBox) is already in use, defaulting to &#x27;groupBox2&#x27;.
cd /build/traverso-f347176/build/src/sheetcanvas &amp;&amp; /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/bin/cmake -E touch /build/traverso-f347176/build/src/sheetcanvas/traversosheetcanvas_autogen/timestamp
cd /build/traverso-f347176/build/src/core &amp;&amp; /nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/bin/cmake -E touch /build/traverso-f347176/build/src/core/traversocore_autogen/timestamp
make[2]: Leaving directory &#x27;/build/traverso-f347176/build&#x27;
make[2]: Leaving directory &#x27;/build/traverso-f347176/build&#x27;
[  3%] Built target traversosheetcanvas_autogen
[  3%] Built target traversocore_autogen
make[1]: Leaving directory &#x27;/build/traverso-f347176/build&#x27;
make: *** [Makefile:159: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
