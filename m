From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raylib: 5.5-unstable-2026-01-20 -> 6.0
Date: Thu, 07 May 2026 06:25:50 +0000
Message-ID: <517458.c4394620372@nixpkgs.nixlore.dev>
In-Reply-To: <517458@nixpkgs.nixlore.dev>
References: <517458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517458#issuecomment-4394620372
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#517458](https://github.com/NixOS/nixpkgs/pull/517458)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517458`
Commit: [`d88e996242dfc2f4ed1e0ec793ad35cc49c1b2e8`](https://github.com/NixOS/nixpkgs/commit/d88e996242dfc2f4ed1e0ec793ad35cc49c1b2e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d88e996242dfc2f4ed1e0ec793ad35cc49c1b2e8..pull/517458/head))
Merge: [`4eda570793f9500f100339f377736241f0bbc290`](https://github.com/NixOS/nixpkgs/commit/4eda570793f9500f100339f377736241f0bbc290)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/25478594469

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- chickenPackages_5.chickenEggs.raylib
- eepers
- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- python314Packages.raylib-python-cffi
- python314Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- snekim

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- chickenPackages_5.chickenEggs.raylib
- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- python314Packages.raylib-python-cffi
- python314Packages.raylib-python-cffi.dist
- raylib
- raylib-games
- snekim

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- python314Packages.raylib-python-cffi
- python314Packages.raylib-python-cffi.dist

  :white_check_mark: 4 packages built:

- chickenPackages_5.chickenEggs.raylib
- raylib
- raylib-games
- snekim

---

Error logs: `x86_64-darwin`

python313Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/include -I/nix/store/qa0wcdwsjqw3sh24ilinaxj1zyq3hj46-raygui-4.0/include -I/nix/store/2j9mxsmm9qyy6afi94d62hmyyp3lwcwa-physac-1.1-unstable-2023-12-11/include -I/nix/store/ynmja1sb1xjpaapbs95hyi8kbf8fnc9j-glfw-3.4/include -I/nix/store/0p175zdb6gxjnxps1bbkxkj4qdfcy5hy-libffi-40-dev/include -I/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/include/python3.13 -c build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c:36808:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36808 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c:36822:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36822 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.o -L/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/lib -o build/lib.macosx-14.0-x86_64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-x86_64-cpython-314/build/temp.macosx-14.0-x86_64-cpython-314
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/include -I/nix/store/qa0wcdwsjqw3sh24ilinaxj1zyq3hj46-raygui-4.0/include -I/nix/store/2j9mxsmm9qyy6afi94d62hmyyp3lwcwa-physac-1.1-unstable-2023-12-11/include -I/nix/store/ynmja1sb1xjpaapbs95hyi8kbf8fnc9j-glfw-3.4/include -I/nix/store/0p175zdb6gxjnxps1bbkxkj4qdfcy5hy-libffi-40-dev/include -I/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/include/python3.14 -c build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.c -o build/temp.macosx-14.0-x86_64-cpython-314/build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.c:36808:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36808 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.c:36822:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36822 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/ra5apf9bax5cq4i24laiqmx9jsfhc8zs-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-x86_64-cpython-314/build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.o -L/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib -o build/lib.macosx-14.0-x86_64-cpython-314/raylib/_raylib_cffi.cpython-314-darwin.so /nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/k1h895j2j5xf9c9g5sp3v1rvika2ihpf-raylib-6.0/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/b27wqif15k5b2k7j13ajh401d2g4a9m6-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- python314Packages.raylib-python-cffi
- python314Packages.raylib-python-cffi.dist

  :white_check_mark: 4 packages built:

- chickenPackages_5.chickenEggs.raylib
- raylib
- raylib-games
- snekim

---

Error logs: `aarch64-darwin`

python313Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/include -I/nix/store/hw99wj9icrhf15jjl4jgnh2ccsk6s2sw-raygui-4.0/include -I/nix/store/xjn8l3r2hr8akyq8wnjg6sx1hsqf426v-physac-1.1-unstable-2023-12-11/include -I/nix/store/r2nl0vy1cr7r2nx9f72cg7dpfjjndhm5-glfw-3.4/include -I/nix/store/89chwnfifq090qsnq6fmy8pcqypbpry8-libffi-40-dev/include -I/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/include/python3.13 -c build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:36808:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36808 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:36822:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36822 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -L/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib -o build/lib.macosx-14.0-arm64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/include -I/nix/store/hw99wj9icrhf15jjl4jgnh2ccsk6s2sw-raygui-4.0/include -I/nix/store/xjn8l3r2hr8akyq8wnjg6sx1hsqf426v-physac-1.1-unstable-2023-12-11/include -I/nix/store/r2nl0vy1cr7r2nx9f72cg7dpfjjndhm5-glfw-3.4/include -I/nix/store/89chwnfifq090qsnq6fmy8pcqypbpry8-libffi-40-dev/include -I/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/include/python3.14 -c build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c:36808:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36808 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c:36822:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36822 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/include/raylib.h:1119:49: note: passing argument to parameter &#x27;callback&#x27; here
 1119 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/v71w9q1n9gx7qv65xh8d2j4dlxbck0w4-tzdata-2026a/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.o -L/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib -o build/lib.macosx-14.0-arm64-cpython-314/raylib/_raylib_cffi.cpython-314-darwin.so /nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/smxhy1wsy15ii1q61g7fkl3sjaaihsjz-raylib-6.0/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
