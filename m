From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Tue, 26 Aug 2025 16:28:34 +0000
Message-ID: <437137.c3224907004@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3224907004
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437137`
Commit: `90527bc1a21fdc350749ce59877e859db112b4e4`

---
### `aarch64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- magnetophonDSP.ConstantDetuneChorus
- magnetophonDSP.VoiceOfFaust

  :x: 10 packages failed to build:

- emscriptenPackages.json_c
- emscriptenPackages.json_c.dev
- emscriptenPackages.libxml2
- emscriptenPackages.libxml2.bin
- emscriptenPackages.libxml2.dev
- emscriptenPackages.libxml2.devdoc
- emscriptenPackages.xmlmirror
- emscriptenPackages.xmlmirror.doc
- emscriptenPackages.zlib
- llvmPackages_21.libc

  :white_check_mark: 86 packages built:

- angle
- bolt_21
- bolt_21.dev
- clang_21
- emscripten
- faust
- faust2alqt
- faust2alsa
- faust2csound
- faust2firefox
- faust2jack
- faust2jackrust
- faust2jaqt
- faust2ladspa
- faust2lv2
- faust2sc
- faustPhysicalModeling
- faustlive
- flameshot
- flang_21
- fluent-icon-theme
- guitarix
- kapitonov-plugins-pack
- ladybird
- lld_21
- lld_21.dev
- lld_21.lib
- lldb_21
- lldb_21.dev
- llvmPackages_21.bintools
- llvmPackages_21.bintools-unwrapped
- llvmPackages_21.bintoolsNoLibc
- llvmPackages_21.clang-manpages
- llvmPackages_21.clang-manpages.debug
- llvmPackages_21.clang-tools
- llvmPackages_21.clang-unwrapped
- llvmPackages_21.clang-unwrapped.debug
- llvmPackages_21.clang-unwrapped.dev
- llvmPackages_21.clang-unwrapped.lib
- llvmPackages_21.clang-unwrapped.python
- llvmPackages_21.clangNoCompilerRt
- llvmPackages_21.clangNoCompilerRtWithLibc
- llvmPackages_21.clangNoLibc
- llvmPackages_21.clangNoLibcxx
- llvmPackages_21.clangUseLLVM
- llvmPackages_21.clangWithLibcAndBasicRtAndLibcxx
- llvmPackages_21.compiler-rt
- llvmPackages_21.compiler-rt-no-libc
- llvmPackages_21.compiler-rt-no-libc.dev
- llvmPackages_21.compiler-rt.dev
- llvmPackages_21.libc-full
- llvmPackages_21.libc-full.dev
- llvmPackages_21.libcxx
- llvmPackages_21.libcxx.dev
- llvmPackages_21.libcxxClang
- llvmPackages_21.libcxxStdenv
- llvmPackages_21.libllvm
- llvmPackages_21.libllvm.dev
- llvmPackages_21.libllvm.lib
- llvmPackages_21.libllvm.python
- llvmPackages_21.libunwind
- llvmPackages_21.libunwind.dev
- llvmPackages_21.lldb-manpages
- llvmPackages_21.lldbPlugins.llef
- llvmPackages_21.llvm-manpages
- llvmPackages_21.mlir
- llvmPackages_21.mlir.dev
- llvmPackages_21.openmp
- llvmPackages_21.openmp.dev
- llvmPackages_21.stdenv
- llvmPackages_21.tblgen
- magnetophonDSP.CharacterCompressor
- magnetophonDSP.CompBus
- magnetophonDSP.LazyLimiter
- magnetophonDSP.MBdistortion
- magnetophonDSP.RhythmDelay
- magnetophonDSP.faustCompressors
- magnetophonDSP.pluginUtils
- magnetophonDSP.shelfMultiBand
- mooSpace
- open-music-kontrollers.mephisto
- tambura
- terragrunt
- tests.cc-wrapper.llvmTests.llvmPackages_21.clang
- tests.cc-wrapper.llvmTests.llvmPackages_21.libcxx
- tests.cc-wrapper.supported

---

Error logs: `aarch64-linux`

emscriptenPackages.zlib
<pre>/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/inftrees.o inftrees.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/trees.o trees.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/zutil.o zutil.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/compress.o compress.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/uncompr.o uncompr.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzclose.o gzclose.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzlib.o gzlib.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzread.o gzread.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN  -DPIC -c -o objs/gzwrite.o gzwrite.c
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -fPIC -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o libz.so.1.3.1 adler32.lo crc32.lo deflate.lo infback.lo inffast.lo inflate.lo inftrees.lo trees.lo zutil.lo compress.lo uncompr.lo gzclose.lo gzlib.lo gzread.lo gzwrite.lo  -lc
emcc: warning: object file output extension (.so) used for non-object output.  If you meant to build an object file please use `-c, `-r`, or `-shared` [-Wemcc]
rm -f libz.so libz.so.1
ln -s libz.so.1.3.1 libz.so
ln -s libz.so.1.3.1 libz.so.1
/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/bin/emcc -O3 -D_LARGEFILE64_SOURCE=1 -DHAVE_HIDDEN -o examplesh example.o  -L. libz.so.1.3.1
wasm-ld: error: unknown file type: libz.so.1.3.1
emcc: error: &#x27;/nix/store/9i9jly0d79b3l21qqjp32nyrpyyqhsgl-emscripten-llvm-4.0.12/bin/wasm-ld -o examplesh.wasm example.o -L. libz.so.1.3.1 -L/build/zlib-1.3.1/.emscriptencache/sysroot/lib/wasm32-emscripten -L/nix/store/bpb99wcx5z5kwr454qm1ra3kl2502fnj-emscripten-4.0.12/share/emscripten/src/lib -lGL-getprocaddr -lal -lhtml5 -lstubs -lnoexit -lc -ldlmalloc -lcompiler_rt -lc++-noexcept -lc++abi-noexcept -lsockets -mllvm -combiner-global-alias-analysis=false -mllvm -enable-emscripten-sjlj -mllvm -disable-lsr /build/tmpn5lw37m7libemscripten_js_symbols.so --strip-debug --export=_emscripten_stack_alloc --export=__wasm_call_ctors --export=emscripten_stack_get_current --export=_emscripten_stack_restore --export-if-defined=__start_em_asm --export-if-defined=__stop_em_asm --export-if-defined=__start_em_lib_deps --export-if-defined=__stop_em_lib_deps --export-if-defined=__start_em_js --export-if-defined=__stop_em_js --export-if-defined=main --export-if-defined=__main_argc_argv --export-table -z stack-size=65536 --no-growable-memory --initial-heap=16777216 --no-entry --table-base=1 --global-base=1024&#x27; failed (returned 1)
make: *** [Makefile:291: examplesh] Error 1
emmake: error: &#x27;make&#x27; failed (returned 2)
</pre>

llvmPackages_21.libc
<pre>[1301/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o
[1302/1802] Building ASM object compiler-rt/lib/builtins/CMakeFiles/clang_rt.builtins-aarch64.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o
[1303/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.vscanf.dir/vscanf.cpp.o
[1304/1802] Building CXX object libc/src/stdlib/CMakeFiles/libc.src.stdlib.strfromf.dir/strfromf.cpp.o
[1305/1802] Building CXX object libc/src/stdlib/CMakeFiles/libc.src.stdlib.strfromd.dir/strfromd.cpp.o
[1306/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.fscanf.dir/fscanf.cpp.o
[1307/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.vfprintf.dir/vfprintf.cpp.o
[1308/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.printf.dir/printf.cpp.o
[1309/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.vsnprintf.dir/vsnprintf.cpp.o
[1310/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.vsprintf.dir/vsprintf.cpp.o
[1311/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.sprintf.dir/sprintf.cpp.o
[1312/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.vprintf.dir/vprintf.cpp.o
[1313/1802] Building CXX object libc/src/stdio/generic/CMakeFiles/libc.src.stdio.generic.fprintf.dir/fprintf.cpp.o
[1314/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.vasprintf.dir/vasprintf.cpp.o
[1315/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.snprintf.dir/snprintf.cpp.o
[1316/1802] Building CXX object libc/src/stdio/CMakeFiles/libc.src.stdio.asprintf.dir/asprintf.cpp.o
[1317/1802] Building CXX object compiler-rt/lib/msan/CMakeFiles/clang_rt.msan-aarch64.dir/msan_interceptors.cpp.o
[1318/1802] Building CXX object compiler-rt/lib/tsan/rtl/CMakeFiles/clang_rt.tsan-aarch64.dir/tsan_interceptors_posix.cpp.o
[1319/1802] Building CXX object compiler-rt/lib/asan/CMakeFiles/RTAsan.aarch64.dir/asan_interceptors.cpp.o
ninja: build stopped: subcommand failed.</pre>
