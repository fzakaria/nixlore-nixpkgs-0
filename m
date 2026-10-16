From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: 6.0 -> 6.2; raylib-games: 2026-05-07 -> 0-unstable-2026-08-13
Date: Fri, 16 Oct 2026 16:04:00 +0000
Message-ID: <574886.c6219499558@nixpkgs.nixlore.dev>
In-Reply-To: <574886@nixpkgs.nixlore.dev>
References: <574886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574886#issuecomment-6219499558
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#574886](https://github.com/NixOS/nixpkgs/pull/574886)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 574886`
Commit: [`bf5d2b4e21b6350aff3ee70129fac1606ffccd33`](https://github.com/NixOS/nixpkgs/commit/bf5d2b4e21b6350aff3ee70129fac1606ffccd33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf5d2b4e21b6350aff3ee70129fac1606ffccd33..pull/574886/head))
Merge: [`a13812b9dc7c226ae254334aceb0e72f8c085e0a`](https://github.com/NixOS/nixpkgs/commit/a13812b9dc7c226ae254334aceb0e72f8c085e0a)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/38927959832

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- chickenPackages_5.chickenEggs.raylib
- eepers
- python313Packages.raylib
- python313Packages.raylib.dist
- python314Packages.raylib
- python314Packages.raylib.dist
- raylib
- raylib-games
- snekim

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- chickenPackages_5.chickenEggs.raylib
- eepers
- python313Packages.raylib
- python313Packages.raylib.dist
- python314Packages.raylib
- python314Packages.raylib.dist
- raylib
- raylib-games
- snekim

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- python313Packages.raylib
- python313Packages.raylib.dist
- python314Packages.raylib
- python314Packages.raylib.dist
- raylib-games

  :white_check_mark: 4 packages built:

- chickenPackages_5.chickenEggs.raylib
- eepers
- raylib
- snekim

---

Error logs: `aarch64-darwin`

python313Packages.raylib
<pre>clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/include -I/nix/store/886k6680a3lc8rkh3mi43vjyf1pg1nys-raygui-5.0/include -I/nix/store/m934g5bica0hlp4kpnf1a1xwmi2w7gl6-physac-1.1-unstable-2023-12-11/include -I/nix/store/4f53v5jc18gn3sv1c9mbcd86s32c8yfz-glfw-3.4-dev/include -I/nix/store/s2pkppp706wvzhgv71n4zmwh5pyfrv6c-libffi-40-dev/include -I/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/include/python3.13 -c build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:38537:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 38537 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/include/raylib.h:1120:49: note: passing argument to parameter &#x27;callback&#x27; here
 1120 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:38551:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 38551 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/include/raylib.h:1120:49: note: passing argument to parameter &#x27;callback&#x27; here
 1120 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/rhri8qncla0wkx4wpl10a48lxai3ng5b-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/rhri8qncla0wkx4wpl10a48lxai3ng5b-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -L/nix/store/ydlh8id2c98nnlhiy87hwhalg501p1j5-python3-3.13.15/lib -o build/lib.macosx-14.0-arm64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/v1zb8pqd25hsj0wd748nfczsa8ygciba-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.raylib
<pre>clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/include -I/nix/store/886k6680a3lc8rkh3mi43vjyf1pg1nys-raygui-5.0/include -I/nix/store/m934g5bica0hlp4kpnf1a1xwmi2w7gl6-physac-1.1-unstable-2023-12-11/include -I/nix/store/4f53v5jc18gn3sv1c9mbcd86s32c8yfz-glfw-3.4-dev/include -I/nix/store/s2pkppp706wvzhgv71n4zmwh5pyfrv6c-libffi-40-dev/include -I/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/include/python3.14 -c build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c:38537:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 38537 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/include/raylib.h:1120:49: note: passing argument to parameter &#x27;callback&#x27; here
 1120 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c:38551:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 38551 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/include/raylib.h:1120:49: note: passing argument to parameter &#x27;callback&#x27; here
 1120 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/rhri8qncla0wkx4wpl10a48lxai3ng5b-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/rhri8qncla0wkx4wpl10a48lxai3ng5b-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.o -L/nix/store/0kcws5blwbdyxqxjd1w8hjipz61xny3k-python3-3.14.7/lib -o build/lib.macosx-14.0-arm64-cpython-314/raylib/_raylib_cffi.cpython-314-darwin.so /nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/a5cvbxyf8a7mqk2h69i0qnfq31bnv9nm-raylib-6.2/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/v1zb8pqd25hsj0wd748nfczsa8ygciba-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

raylib-games
<pre>make[1]: Entering directory &#x27;/nix/build/nix-4705-1937441996/source/light_my_ritual/src&#x27;
clang -c light_my_ritual.c -o light_my_ritual.o -Wall -std=c99 -D_DEFAULT_SOURCE -Wno-missing-braces -s -O1 -I. -IC:/GitHub/raylib/src -IC:/GitHub/raylib/src/external -DPLATFORM_DESKTOP
clang: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
clang -c screen_logo.c -o screen_logo.o -Wall -std=c99 -D_DEFAULT_SOURCE -Wno-missing-braces -s -O1 -I. -IC:/GitHub/raylib/src -IC:/GitHub/raylib/src/external -DPLATFORM_DESKTOP
clang: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
clang -c screen_title.c -o screen_title.o -Wall -std=c99 -D_DEFAULT_SOURCE -Wno-missing-braces -s -O1 -I. -IC:/GitHub/raylib/src -IC:/GitHub/raylib/src/external -DPLATFORM_DESKTOP
clang: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
clang -c screen_gameplay.c -o screen_gameplay.o -Wall -std=c99 -D_DEFAULT_SOURCE -Wno-missing-braces -s -O1 -I. -IC:/GitHub/raylib/src -IC:/GitHub/raylib/src/external -DPLATFORM_DESKTOP
clang: warning: argument unused during compilation: &#x27;-s&#x27; [-Wunused-command-line-argument]
clang -o light_my_ritual  light_my_ritual.o  screen_logo.o  screen_title.o  screen_gameplay.o -Wall -std=c99 -D_DEFAULT_SOURCE -Wno-missing-braces -s -O1 -I. -IC:/GitHub/raylib/src -IC:/GitHub/raylib/src/external -L. -LC:/GitHub/raylib/src -LC:/GitHub/raylib/src -lraylib -framework OpenGL -framework Cocoa -framework IOKit -framework CoreAudio -framework CoreVideo -framework QuartzCore -DPLATFORM_DESKTOP
ld: warning: directory not found for option &#x27;-LC:/GitHub/raylib/src&#x27;
ld: warning: directory not found for option &#x27;-LC:/GitHub/raylib/src&#x27;
ld: warning: option -s is obsolete and being ignored
make[1]: Leaving directory &#x27;/nix/build/nix-4705-1937441996/source/light_my_ritual/src&#x27;
make: Leaving directory &#x27;/nix/build/nix-4705-1937441996/source/light_my_ritual/src&#x27;
make: Entering directory &#x27;/nix/build/nix-4705-1937441996/source/raylife/src&#x27;
gcc ./raylife.c -I ./external/raylib-5.5/src/ -L ./external/raylib-5.5/src/ -lraylib -lGL -lm -lpthread -ldl -lrt -lX11 -o raylife
make: gcc: No such file or directory
make: *** [makefile:6: all] Error 127
make: Leaving directory &#x27;/nix/build/nix-4705-1937441996/source/raylife/src&#x27;</pre>
