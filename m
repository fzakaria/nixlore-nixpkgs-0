From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Fri, 23 Jan 2026 12:33:21 +0000
Message-ID: <483022.c3790036057@nixpkgs.nixlore.dev>
In-Reply-To: <483022@nixpkgs.nixlore.dev>
References: <483022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483022#issuecomment-3790036057
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#483022](https://github.com/NixOS/nixpkgs/pull/483022)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483022`
Commit: [`2c66d6c822da66e707269da91679279ff647065e`](https://github.com/NixOS/nixpkgs/commit/2c66d6c822da66e707269da91679279ff647065e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c66d6c822da66e707269da91679279ff647065e..pull/483022/head))
Merge: [`1177887086e311511b465ce87ac6dd1c2d5f6b56`](https://github.com/NixOS/nixpkgs/commit/1177887086e311511b465ce87ac6dd1c2d5f6b56)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21283899784

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- eepers
- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- snekim

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- snekim

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist

  :white_check_mark: 3 packages built:

- raylib
- raylib-games
- snekim

---

Error logs: `x86_64-darwin`

python312Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-x86_64-cpython-312/build/temp.macosx-14.0-x86_64-cpython-312
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/pmgkd058yykmxzascwdy9vsznvhma8jw-libxcrypt-4.5.2/include -D_CFFI_NO_LIMITED_API -I/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/include -I/nix/store/r329mmgpvp7gzbxkcfywm900pwgbvzy0-raygui/include -I/nix/store/kbb8nlcxiz223fw2d2h9x63s7i4w4h77-physac-1.1-unstable-2023-12-11/include -I/nix/store/js47yi8z7dxqss81a1a4b76i3v6jphvb-glfw-3.4/include -I/nix/store/y1hy7s3b50lk4nd2za7n4ii4k06295wf-libffi-40-dev/include -I/nix/store/gvchc8s60rv5wadi7qbm8aqkyfj87g37-python3-3.12.12/include/python3.12 -c build/temp.macosx-14.0-x86_64-cpython-312/raylib._raylib_cffi.c -o build/temp.macosx-14.0-x86_64-cpython-312/build/temp.macosx-14.0-x86_64-cpython-312/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-x86_64-cpython-312/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-x86_64-cpython-312/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/pmgkd058yykmxzascwdy9vsznvhma8jw-libxcrypt-4.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/fimki7qh7hdl187vsr3p225k89rc6whv-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/pmgkd058yykmxzascwdy9vsznvhma8jw-libxcrypt-4.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/fimki7qh7hdl187vsr3p225k89rc6whv-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-x86_64-cpython-312/build/temp.macosx-14.0-x86_64-cpython-312/raylib._raylib_cffi.o -L/nix/store/gvchc8s60rv5wadi7qbm8aqkyfj87g37-python3-3.12.12/lib -o build/lib.macosx-14.0-x86_64-cpython-312/raylib/_raylib_cffi.cpython-312-darwin.so /nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/74np3v1r7dx2wm91j6ca3zwjv2afq20y-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/include -I/nix/store/r329mmgpvp7gzbxkcfywm900pwgbvzy0-raygui/include -I/nix/store/kbb8nlcxiz223fw2d2h9x63s7i4w4h77-physac-1.1-unstable-2023-12-11/include -I/nix/store/js47yi8z7dxqss81a1a4b76i3v6jphvb-glfw-3.4/include -I/nix/store/y1hy7s3b50lk4nd2za7n4ii4k06295wf-libffi-40-dev/include -I/nix/store/b0rnpj5jf4zx369plzy5rgg6b8fp7ch9-python3-3.13.11/include/python3.13 -c build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/fimki7qh7hdl187vsr3p225k89rc6whv-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/fimki7qh7hdl187vsr3p225k89rc6whv-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.o -L/nix/store/b0rnpj5jf4zx369plzy5rgg6b8fp7ch9-python3-3.13.11/lib -o build/lib.macosx-14.0-x86_64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/ksmah0j8dd9xsib60izb9105dvd09497-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/74np3v1r7dx2wm91j6ca3zwjv2afq20y-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist
- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist

  :white_check_mark: 3 packages built:

- raylib
- raylib-games
- snekim

---

Error logs: `aarch64-darwin`

python312Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-arm64-cpython-312/build/temp.macosx-14.0-arm64-cpython-312
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -I/nix/store/3mvfdgnfvm8m57mhg82imgzxg4zp5iqi-libxcrypt-4.5.2/include -D_CFFI_NO_LIMITED_API -I/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/include -I/nix/store/d2iyq9v06jz211wfswcb7416h4mhpgn1-raygui/include -I/nix/store/9s8zardx5aypca9bzhp40rx6c8gi6ybj-physac-1.1-unstable-2023-12-11/include -I/nix/store/19hw47fqjxkldyap98by03r8vr2cl7n0-glfw-3.4/include -I/nix/store/iz4q9hqqkgmjsy3sds3vf4jp7c5mnxjj-libffi-40-dev/include -I/nix/store/47pv2m9ykvr8fqb14mkniqqbs5rpa1sj-python3-3.12.12/include/python3.12 -c build/temp.macosx-14.0-arm64-cpython-312/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-312/build/temp.macosx-14.0-arm64-cpython-312/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-312/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-312/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/3mvfdgnfvm8m57mhg82imgzxg4zp5iqi-libxcrypt-4.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/j1kksfn4vh2fsllh025ihyx033awc15m-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/3mvfdgnfvm8m57mhg82imgzxg4zp5iqi-libxcrypt-4.5.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/j1kksfn4vh2fsllh025ihyx033awc15m-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-arm64-cpython-312/build/temp.macosx-14.0-arm64-cpython-312/raylib._raylib_cffi.o -L/nix/store/47pv2m9ykvr8fqb14mkniqqbs5rpa1sj-python3-3.12.12/lib -o build/lib.macosx-14.0-arm64-cpython-312/raylib/_raylib_cffi.cpython-312-darwin.so /nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/5yp55mb61iz4m2fh2p46zzx5ycgmp4vy-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/include -I/nix/store/d2iyq9v06jz211wfswcb7416h4mhpgn1-raygui/include -I/nix/store/9s8zardx5aypca9bzhp40rx6c8gi6ybj-physac-1.1-unstable-2023-12-11/include -I/nix/store/19hw47fqjxkldyap98by03r8vr2cl7n0-glfw-3.4/include -I/nix/store/iz4q9hqqkgmjsy3sds3vf4jp7c5mnxjj-libffi-40-dev/include -I/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/include/python3.13 -c build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/j1kksfn4vh2fsllh025ihyx033awc15m-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.50.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/j1kksfn4vh2fsllh025ihyx033awc15m-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -L/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/lib -o build/lib.macosx-14.0-arm64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/qw0ng053bq06z8n4s7h8k59x2sbz3ijw-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/5yp55mb61iz4m2fh2p46zzx5ycgmp4vy-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
