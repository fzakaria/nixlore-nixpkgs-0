From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oscar64: v1.32.263 -> v1.32.265
Date: Sat, 01 Nov 2025 21:24:37 +0000
Message-ID: <455571.c3476857956@nixpkgs.nixlore.dev>
In-Reply-To: <455571@nixpkgs.nixlore.dev>
References: <455571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455571#issuecomment-3476857956
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455571`
Commit: [`4a06d551ffb546213704ed0fd44428efee2a2bf3`](https://github.com/NixOS/nixpkgs/commit/4a06d551ffb546213704ed0fd44428efee2a2bf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a06d551ffb546213704ed0fd44428efee2a2bf3..pull/455571/head))
Merge: [`bd20e3aeddf4fe971582723643a07989036e3637`](https://github.com/NixOS/nixpkgs/commit/bd20e3aeddf4fe971582723643a07989036e3637)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/19002655947

---
### `x86_64-linux`

  :x: 1 package failed to build:

- oscar64

---

Error logs: `x86_64-linux`

oscar64
<pre>/build/source/bin/oscar64 -ea -g -O3 -n opp_string_init.cpp
Running emulation...
Emulation result 0
make[1]: Leaving directory &#x27;/build/source/autotest&#x27;
make: Leaving directory &#x27;/build/source/make&#x27;
checkPhase completed in 2 minutes 23 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j4 SHELL=/nix/store/ciarnmsx8lvsrmdbjddpmx0pqjrm8imb-bash-5.3p3/bin/bash -C ./make prefix=\$\(out\) install
make: Entering directory &#x27;/build/source/make&#x27;
echo &quot;makedir&quot;
makedir
Linking compiler...
c++ -g -O2 -std=c++11 -Wno-switch /build/source/build/Assembler.o /build/source/build/ByteCodeGenerator.o /build/source/build/CompilationUnits.o /build/source/build/Compiler.o /build/source/build/Compression.o /build/source/build/Constexpr.o /build/source/build/Declaration.o /build/source/build/Disassembler.o /build/source/build/DiskImage.o /build/source/build/Emulator.o /build/source/build/Errors.o /build/source/build/GlobalAnalyzer.o /build/source/build/GlobalOptimizer.o /build/source/build/Ident.o /build/source/build/InterCode.o /build/source/build/InterCodeGenerator.o /build/source/build/Linker.o /build/source/build/MachineTypes.o /build/source/build/NativeCodeGenerator.o /build/source/build/NativeCodeOutliner.o /build/source/build/NumberSet.o /build/source/build/Parser.o /build/source/build/Preprocessor.o /build/source/build/Scanner.o /build/source/build/oscar64.o -lrt -lpthread -o /build/source/bin/oscar64
Installing to /nix/store/qp59sf00cjb3jx6ja1s7bchhr17fzgcq-oscar64-1.32.265
install -m 755 /build/source/bin/oscar64 /nix/store/qp59sf00cjb3jx6ja1s7bchhr17fzgcq-oscar64-1.32.265/bin
install -m 644 /build/source/include/assert.h /build/source/include/conio.h /build/source/include/crt.h /build/source/include/ctype.h /build/source/include/fixmath.h /build/source/include/inttypes.h /build/source/include/iso646.h /build/source/include/limits.h /build/source/include/math.h /build/source/include/oscar.h /build/source/include/petscii.h /build/source/include/setjmp.h /build/source/include/stdarg.h /build/source/include/stdbool.h /build/source/include/stddef.h /build/source/include/stdint.h /build/source/include/stdio.h /build/source/include/stdlib.h /build/source/include/string.h /build/source/include/time.h /build/source/include/assert.c /build/source/include/conio.c /build/source/include/crt.c /build/source/include/ctype.c /build/source/include/fixmath.c /build/source/include/inttypes.c /build/source/include/math.c /build/source/include/oscar.c /build/source/include/setjmp.c /build/source/include/stdio.c /build/source/include/stdlib.c /build/source/include/string.c /build/source/include/time.c /nix/store/qp59sf00cjb3jx6ja1s7bchhr17fzgcq-oscar64-1.32.265/include/oscar64
install: target &#x27;/nix/store/qp59sf00cjb3jx6ja1s7bchhr17fzgcq-oscar64-1.32.265/include/oscar64&#x27;: No such file or directory
make: *** [makefile:99: install] Error 1
make: Leaving directory &#x27;/build/source/make&#x27;</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- oscar64

---

Error logs: `aarch64-linux`

oscar64
<pre>/build/source/bin/oscar64 -ea -g -O3 -n opp_string_init.cpp
Running emulation...
Emulation result 0
make[1]: Leaving directory &#x27;/build/source/autotest&#x27;
make: Leaving directory &#x27;/build/source/make&#x27;
checkPhase completed in 1 minutes 18 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j4 SHELL=/nix/store/kkah9dhf55harqvqpqpk61ggzac5b8mg-bash-5.3p3/bin/bash -C ./make prefix=\$\(out\) install
make: Entering directory &#x27;/build/source/make&#x27;
echo &quot;makedir&quot;
makedir
Linking compiler...
c++ -g -O2 -std=c++11 -Wno-switch /build/source/build/Assembler.o /build/source/build/ByteCodeGenerator.o /build/source/build/CompilationUnits.o /build/source/build/Compiler.o /build/source/build/Compression.o /build/source/build/Constexpr.o /build/source/build/Declaration.o /build/source/build/Disassembler.o /build/source/build/DiskImage.o /build/source/build/Emulator.o /build/source/build/Errors.o /build/source/build/GlobalAnalyzer.o /build/source/build/GlobalOptimizer.o /build/source/build/Ident.o /build/source/build/InterCode.o /build/source/build/InterCodeGenerator.o /build/source/build/Linker.o /build/source/build/MachineTypes.o /build/source/build/NativeCodeGenerator.o /build/source/build/NativeCodeOutliner.o /build/source/build/NumberSet.o /build/source/build/Parser.o /build/source/build/Preprocessor.o /build/source/build/Scanner.o /build/source/build/oscar64.o -lrt -lpthread -o /build/source/bin/oscar64
Installing to /nix/store/hqiqxra4mhk4kqghwpm17y44srpnvbv8-oscar64-1.32.265
install -m 755 /build/source/bin/oscar64 /nix/store/hqiqxra4mhk4kqghwpm17y44srpnvbv8-oscar64-1.32.265/bin
install -m 644 /build/source/include/assert.h /build/source/include/conio.h /build/source/include/crt.h /build/source/include/ctype.h /build/source/include/fixmath.h /build/source/include/inttypes.h /build/source/include/iso646.h /build/source/include/limits.h /build/source/include/math.h /build/source/include/oscar.h /build/source/include/petscii.h /build/source/include/setjmp.h /build/source/include/stdarg.h /build/source/include/stdbool.h /build/source/include/stddef.h /build/source/include/stdint.h /build/source/include/stdio.h /build/source/include/stdlib.h /build/source/include/string.h /build/source/include/time.h /build/source/include/assert.c /build/source/include/conio.c /build/source/include/crt.c /build/source/include/ctype.c /build/source/include/fixmath.c /build/source/include/inttypes.c /build/source/include/math.c /build/source/include/oscar.c /build/source/include/setjmp.c /build/source/include/stdio.c /build/source/include/stdlib.c /build/source/include/string.c /build/source/include/time.c /nix/store/hqiqxra4mhk4kqghwpm17y44srpnvbv8-oscar64-1.32.265/include/oscar64
install: target &#x27;/nix/store/hqiqxra4mhk4kqghwpm17y44srpnvbv8-oscar64-1.32.265/include/oscar64&#x27;: No such file or directory
make: *** [makefile:99: install] Error 1
make: Leaving directory &#x27;/build/source/make&#x27;</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- oscar64

---

Error logs: `x86_64-darwin`

oscar64
<pre>/nix/build/nix-38706-79994972/source/bin/oscar64 -ea -g -O3 -n opp_string_init.cpp
Running emulation...
Emulation result 0
make[1]: Leaving directory &#x27;/nix/build/nix-38706-79994972/source/autotest&#x27;
make: Leaving directory &#x27;/nix/build/nix-38706-79994972/source/make&#x27;
checkPhase completed in 4 minutes 11 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/r48xc0431lrq2xaxnwq6f0iwd88373cy-bash-5.3p3/bin/bash -C ./make prefix=\$\(out\) install
make: Entering directory &#x27;/nix/build/nix-38706-79994972/source/make&#x27;
echo &quot;makedir&quot;
makedir
Linking compiler...
c++ -g -O2 -std=c++11 -Wno-switch /nix/build/nix-38706-79994972/source/build/Assembler.o /nix/build/nix-38706-79994972/source/build/ByteCodeGenerator.o /nix/build/nix-38706-79994972/source/build/CompilationUnits.o /nix/build/nix-38706-79994972/source/build/Compiler.o /nix/build/nix-38706-79994972/source/build/Compression.o /nix/build/nix-38706-79994972/source/build/Constexpr.o /nix/build/nix-38706-79994972/source/build/Declaration.o /nix/build/nix-38706-79994972/source/build/Disassembler.o /nix/build/nix-38706-79994972/source/build/DiskImage.o /nix/build/nix-38706-79994972/source/build/Emulator.o /nix/build/nix-38706-79994972/source/build/Errors.o /nix/build/nix-38706-79994972/source/build/GlobalAnalyzer.o /nix/build/nix-38706-79994972/source/build/GlobalOptimizer.o /nix/build/nix-38706-79994972/source/build/Ident.o /nix/build/nix-38706-79994972/source/build/InterCode.o /nix/build/nix-38706-79994972/source/build/InterCodeGenerator.o /nix/build/nix-38706-79994972/source/build/Linker.o /nix/build/nix-38706-79994972/source/build/MachineTypes.o /nix/build/nix-38706-79994972/source/build/NativeCodeGenerator.o /nix/build/nix-38706-79994972/source/build/NativeCodeOutliner.o /nix/build/nix-38706-79994972/source/build/NumberSet.o /nix/build/nix-38706-79994972/source/build/Parser.o /nix/build/nix-38706-79994972/source/build/Preprocessor.o /nix/build/nix-38706-79994972/source/build/Scanner.o /nix/build/nix-38706-79994972/source/build/oscar64.o -lpthread -o /nix/build/nix-38706-79994972/source/bin/oscar64
Installing to /nix/store/2rxp3y9dhafblk4ks89r2l93knzqb41h-oscar64-1.32.265
install -m 755 /nix/build/nix-38706-79994972/source/bin/oscar64 /nix/store/2rxp3y9dhafblk4ks89r2l93knzqb41h-oscar64-1.32.265/bin
install -m 644 /nix/build/nix-38706-79994972/source/include/assert.h /nix/build/nix-38706-79994972/source/include/conio.h /nix/build/nix-38706-79994972/source/include/crt.h /nix/build/nix-38706-79994972/source/include/ctype.h /nix/build/nix-38706-79994972/source/include/fixmath.h /nix/build/nix-38706-79994972/source/include/inttypes.h /nix/build/nix-38706-79994972/source/include/iso646.h /nix/build/nix-38706-79994972/source/include/limits.h /nix/build/nix-38706-79994972/source/include/math.h /nix/build/nix-38706-79994972/source/include/oscar.h /nix/build/nix-38706-79994972/source/include/petscii.h /nix/build/nix-38706-79994972/source/include/setjmp.h /nix/build/nix-38706-79994972/source/include/stdarg.h /nix/build/nix-38706-79994972/source/include/stdbool.h /nix/build/nix-38706-79994972/source/include/stddef.h /nix/build/nix-38706-79994972/source/include/stdint.h /nix/build/nix-38706-79994972/source/include/stdio.h /nix/build/nix-38706-79994972/source/include/stdlib.h /nix/build/nix-38706-79994972/source/include/string.h /nix/build/nix-38706-79994972/source/include/time.h /nix/build/nix-38706-79994972/source/include/assert.c /nix/build/nix-38706-79994972/source/include/conio.c /nix/build/nix-38706-79994972/source/include/crt.c /nix/build/nix-38706-79994972/source/include/ctype.c /nix/build/nix-38706-79994972/source/include/fixmath.c /nix/build/nix-38706-79994972/source/include/inttypes.c /nix/build/nix-38706-79994972/source/include/math.c /nix/build/nix-38706-79994972/source/include/oscar.c /nix/build/nix-38706-79994972/source/include/setjmp.c /nix/build/nix-38706-79994972/source/include/stdio.c /nix/build/nix-38706-79994972/source/include/stdlib.c /nix/build/nix-38706-79994972/source/include/string.c /nix/build/nix-38706-79994972/source/include/time.c /nix/store/2rxp3y9dhafblk4ks89r2l93knzqb41h-oscar64-1.32.265/include/oscar64
install: target &#x27;/nix/store/2rxp3y9dhafblk4ks89r2l93knzqb41h-oscar64-1.32.265/include/oscar64&#x27;: No such file or directory
make: *** [makefile:99: install] Error 1
make: Leaving directory &#x27;/nix/build/nix-38706-79994972/source/make&#x27;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- oscar64

---

Error logs: `aarch64-darwin`

oscar64
<pre>/nix/build/nix-40224-1464680356/source/bin/oscar64 -ea -g -O3 -n opp_string_init.cpp
Running emulation...
Emulation result 0
make[1]: Leaving directory &#x27;/nix/build/nix-40224-1464680356/source/autotest&#x27;
make: Leaving directory &#x27;/nix/build/nix-40224-1464680356/source/make&#x27;
checkPhase completed in 1 minutes 39 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j3 SHELL=/nix/store/k8a78r7j84kh8vagydpb8zwaqnjch8fd-bash-5.3p3/bin/bash -C ./make prefix=\$\(out\) install
make: Entering directory &#x27;/nix/build/nix-40224-1464680356/source/make&#x27;
echo &quot;makedir&quot;
makedir
Linking compiler...
c++ -g -O2 -std=c++11 -Wno-switch /nix/build/nix-40224-1464680356/source/build/Assembler.o /nix/build/nix-40224-1464680356/source/build/ByteCodeGenerator.o /nix/build/nix-40224-1464680356/source/build/CompilationUnits.o /nix/build/nix-40224-1464680356/source/build/Compiler.o /nix/build/nix-40224-1464680356/source/build/Compression.o /nix/build/nix-40224-1464680356/source/build/Constexpr.o /nix/build/nix-40224-1464680356/source/build/Declaration.o /nix/build/nix-40224-1464680356/source/build/Disassembler.o /nix/build/nix-40224-1464680356/source/build/DiskImage.o /nix/build/nix-40224-1464680356/source/build/Emulator.o /nix/build/nix-40224-1464680356/source/build/Errors.o /nix/build/nix-40224-1464680356/source/build/GlobalAnalyzer.o /nix/build/nix-40224-1464680356/source/build/GlobalOptimizer.o /nix/build/nix-40224-1464680356/source/build/Ident.o /nix/build/nix-40224-1464680356/source/build/InterCode.o /nix/build/nix-40224-1464680356/source/build/InterCodeGenerator.o /nix/build/nix-40224-1464680356/source/build/Linker.o /nix/build/nix-40224-1464680356/source/build/MachineTypes.o /nix/build/nix-40224-1464680356/source/build/NativeCodeGenerator.o /nix/build/nix-40224-1464680356/source/build/NativeCodeOutliner.o /nix/build/nix-40224-1464680356/source/build/NumberSet.o /nix/build/nix-40224-1464680356/source/build/Parser.o /nix/build/nix-40224-1464680356/source/build/Preprocessor.o /nix/build/nix-40224-1464680356/source/build/Scanner.o /nix/build/nix-40224-1464680356/source/build/oscar64.o -lpthread -o /nix/build/nix-40224-1464680356/source/bin/oscar64
Installing to /nix/store/s99ga31q5yqc4d7ifvgn5wbbdvwzvhhw-oscar64-1.32.265
install -m 755 /nix/build/nix-40224-1464680356/source/bin/oscar64 /nix/store/s99ga31q5yqc4d7ifvgn5wbbdvwzvhhw-oscar64-1.32.265/bin
install -m 644 /nix/build/nix-40224-1464680356/source/include/assert.h /nix/build/nix-40224-1464680356/source/include/conio.h /nix/build/nix-40224-1464680356/source/include/crt.h /nix/build/nix-40224-1464680356/source/include/ctype.h /nix/build/nix-40224-1464680356/source/include/fixmath.h /nix/build/nix-40224-1464680356/source/include/inttypes.h /nix/build/nix-40224-1464680356/source/include/iso646.h /nix/build/nix-40224-1464680356/source/include/limits.h /nix/build/nix-40224-1464680356/source/include/math.h /nix/build/nix-40224-1464680356/source/include/oscar.h /nix/build/nix-40224-1464680356/source/include/petscii.h /nix/build/nix-40224-1464680356/source/include/setjmp.h /nix/build/nix-40224-1464680356/source/include/stdarg.h /nix/build/nix-40224-1464680356/source/include/stdbool.h /nix/build/nix-40224-1464680356/source/include/stddef.h /nix/build/nix-40224-1464680356/source/include/stdint.h /nix/build/nix-40224-1464680356/source/include/stdio.h /nix/build/nix-40224-1464680356/source/include/stdlib.h /nix/build/nix-40224-1464680356/source/include/string.h /nix/build/nix-40224-1464680356/source/include/time.h /nix/build/nix-40224-1464680356/source/include/assert.c /nix/build/nix-40224-1464680356/source/include/conio.c /nix/build/nix-40224-1464680356/source/include/crt.c /nix/build/nix-40224-1464680356/source/include/ctype.c /nix/build/nix-40224-1464680356/source/include/fixmath.c /nix/build/nix-40224-1464680356/source/include/inttypes.c /nix/build/nix-40224-1464680356/source/include/math.c /nix/build/nix-40224-1464680356/source/include/oscar.c /nix/build/nix-40224-1464680356/source/include/setjmp.c /nix/build/nix-40224-1464680356/source/include/stdio.c /nix/build/nix-40224-1464680356/source/include/stdlib.c /nix/build/nix-40224-1464680356/source/include/string.c /nix/build/nix-40224-1464680356/source/include/time.c /nix/store/s99ga31q5yqc4d7ifvgn5wbbdvwzvhhw-oscar64-1.32.265/include/oscar64
install: target &#x27;/nix/store/s99ga31q5yqc4d7ifvgn5wbbdvwzvhhw-oscar64-1.32.265/include/oscar64&#x27;: No such file or directory
make: *** [makefile:99: install] Error 1
make: Leaving directory &#x27;/nix/build/nix-40224-1464680356/source/make&#x27;</pre>
