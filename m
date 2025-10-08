From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update arcan
Date: Wed, 08 Oct 2025 13:39:09 +0000
Message-ID: <436263.c3381598288@nixpkgs.nixlore.dev>
In-Reply-To: <436263@nixpkgs.nixlore.dev>
References: <436263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436263#issuecomment-3381598288
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436263`
Commit: [`14cf8de0a024601ef30a0df266960bd7e8b9b998`](https://github.com/NixOS/nixpkgs/commit/14cf8de0a024601ef30a0df266960bd7e8b9b998) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14cf8de0a024601ef30a0df266960bd7e8b9b998..pull/436263/head))
Merge: [`ca0e52dc04df0b05f70ca518289e3ef1ffe39384`](https://github.com/NixOS/nixpkgs/commit/ca0e52dc04df0b05f70ca518289e3ef1ffe39384)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18341598660

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- pipeworld-wrapped
- prio-wrapped
- xarcan

  :white_check_mark: 2 packages built:

- cat9
- durden

---

Error logs: `x86_64-linux`

arcan
<pre>[ 39%] Building C object shmif/CMakeFiles/arcan_shmif_server.dir/__/platform/posix/sem.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_sequences.c.o
[ 39%] Linking C shared library libarcan_shmif_server.so
[ 39%] Built target arcan_shmif_server
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_compress_superblock.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_double_fast.c.o
[ 39%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_fast.c.o
[ 40%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_lazy.c.o
[ 40%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_ldm.c.o
[ 40%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstd_opt.c.o
[ 40%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/compress/zstdmt_compress.c.o
[ 40%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/huf_decompress.c.o
[ 40%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_ddict.c.o
[ 41%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_decompress.c.o
[ 41%] Building C object a12/CMakeFiles/arcan_a12.dir/external/zstd/decompress/zstd_decompress_block.c.o
[ 41%] Linking C shared library libarcan_a12.so
[ 41%] Built target arcan_a12
[ 41%] Linking C static library libsqlite3.a
[ 41%] Built target sqlite3
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cat9-wrapped
- durden-wrapped
- pipeworld-wrapped
- prio-wrapped
- xarcan

  :white_check_mark: 2 packages built:

- cat9
- durden

---

Error logs: `aarch64-linux`

arcan
<pre>  Command failed: 1

   &#x27;/nix/store/h0hdccgw5r28sia1lwaya4hbx10sngqf-cmake-4.1.1/bin/cmake&#x27; &#x27;-DCMAKE_C_COMPILER=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/gcc&#x27; &#x27;-DMAKE_CXX_COMPILER=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/g++&#x27; &#x27;-DCMAKE_BUILD_TYPE=Release&#x27; &#x27;-DCMAKE_INSTALL_PREFIX=/build/fossil-archive/build&#x27; &#x27;-DLIBTYPE=STATIC&#x27; &#x27;-DCMAKE_BUILD_TYPE=Release&#x27; &#x27;-DCMAKE_INSTALL_PREFIX=/build/fossil-archive/build/lwa&#x27; &#x27;-DALSOFT_BACKEND_DSOUND=OFF&#x27; &#x27;-DALSOFT_BACKEND_MMDEVAPI=OFF&#x27; &#x27;-DALSOFT_BACKEND_JACK=OFF&#x27; &#x27;-DALSOFT_BACKEND_COREAUDIO=OFF&#x27; &#x27;-DALSOFT_BACKEND_OPENSL=OFF&#x27; &#x27;-DALSOFT_BACKEND_ALSA=OFF&#x27; &#x27;-DALSOFT_BACKEND_OSS=OFF&#x27; &#x27;-DALSOFT_BACKEND_PULSEAUDIO=OFF&#x27; &#x27;-DALSOFT_BACKEND_PORTAUDIO=OFF&#x27; &#x27;-DALSOFT_BACKEND_SOLARIS=OFF&#x27; &#x27;-DALSOFT_BACKEND_SNDIO=OFF&#x27; &#x27;-DALSOFT_BACKEND_QSA=OFF&#x27; &#x27;-DALSOFT_BACKEND_WAVE=OFF&#x27; &#x27;-DALSOFT_BACKEND_WINMM=OFF&#x27; &#x27;-DALSOFT_MIDI_FLUIDSYNTH=OFF&#x27; &#x27;-DALSOFT_BACKEND_ARCAN=ON&#x27; &#x27;-DALSOFT_REQUIRE_ARCAN=ON&#x27; &#x27;-DALSOFT_EXAMPLES=OFF&#x27; &#x27;-DALSOFT_DLOPEN=OFF&#x27; &#x27;-DALSOFT_UTILS=OFF&#x27; &#x27;-DALSOFT_CONFIG=OFF&#x27; &#x27;-DALSOFT_TESTS=OFF&#x27; &#x27;-DARCAN_SHMIF_LIB=/build/fossil-archive/build/shmif/libarcan_shmif.a&#x27; &#x27;-DARCAN_SHMIF_PATH=/build/fossil-archive/src/shmif&#x27; &#x27;-DARCAN_SHMIF_PLATFORM_HEADER=/build/fossil-archive/src/platform/platform.h&#x27; &#x27;-GUnix Makefiles&#x27; &#x27;-S&#x27; &#x27;/build/fossil-archive/src/../external/git/openal&#x27; &#x27;-B&#x27; &#x27;/build/fossil-archive/build/openal_lwa_static&#x27;

  See also

    /build/fossil-archive/build/openal_lwa-prefix/src/openal_lwa-stamp/openal_lwa-configure-*.log

make[2]: *** [CMakeFiles/openal_lwa.dir/build.make:92: openal_lwa-prefix/src/openal_lwa-stamp/openal_lwa-configure] Error 1
make[1]: *** [CMakeFiles/Makefile2:654: CMakeFiles/openal_lwa.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 25%] Building C object frameserver/avfeed/CMakeFiles/afsrv_avfeed.dir/default/avfeed.c.o
[ 25%] Linking C executable ../../afsrv_avfeed
[ 25%] Built target afsrv_avfeed
[ 25%] Linking C executable ../arcan_xwm
[ 25%] Built target arcan_xwm
[ 25%] Linking C static library libsqlite3.a
[ 25%] Built target sqlite3
make: *** [Makefile:136: all] Error 2</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cat9
- durden

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- cat9
- durden
