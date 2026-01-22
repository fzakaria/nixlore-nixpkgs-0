From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Thu, 22 Jan 2026 06:50:19 +0000
Message-ID: <482548.c3782808262@nixpkgs.nixlore.dev>
In-Reply-To: <482548@nixpkgs.nixlore.dev>
References: <482548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482548#issuecomment-3782808262
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#482548](https://github.com/NixOS/nixpkgs/pull/482548)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482548`
Commit: [`15ebb1a8d3a8723f135db048e4293b7ac7bd58ad`](https://github.com/NixOS/nixpkgs/commit/15ebb1a8d3a8723f135db048e4293b7ac7bd58ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15ebb1a8d3a8723f135db048e4293b7ac7bd58ad..pull/482548/head))
Merge: [`056b1e2c997a86e8c3fd178feb3732d3759f2094`](https://github.com/NixOS/nixpkgs/commit/056b1e2c997a86e8c3fd178feb3732d3759f2094)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/21238345123

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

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

  :white_check_mark: 7 packages built:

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

  :white_check_mark: 3 packages built:

- raylib
- raylib-games
- snekim

---

Error logs: `x86_64-darwin`

python313Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/include -I/nix/store/q81kx45b4grcv9aw21xjzxz0yp1c5svm-raygui/include -I/nix/store/hjskirf77bkiw1mhj63d4ij2v4i7zn6h-physac-1.1-unstable-2023-12-11/include -I/nix/store/krfgnf9izc65n5lh6x4z8bfbxv4jyrjp-glfw-3.4/include -I/nix/store/a3yqa0mhvwyvs0dj1lvqalmcaflq4myn-libffi-40-dev/include -I/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/include/python3.13 -c build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/f0pwm9l9vlqs7nqqydsc74d1grdmwbn7-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/f0pwm9l9vlqs7nqqydsc74d1grdmwbn7-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-x86_64-cpython-313/build/temp.macosx-14.0-x86_64-cpython-313/raylib._raylib_cffi.o -L/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/lib -o build/lib.macosx-14.0-x86_64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/2di6h0ns24lld4knilkxxrgpnk18jyy8-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-x86_64-cpython-314/build/temp.macosx-14.0-x86_64-cpython-314
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/include -I/nix/store/q81kx45b4grcv9aw21xjzxz0yp1c5svm-raygui/include -I/nix/store/hjskirf77bkiw1mhj63d4ij2v4i7zn6h-physac-1.1-unstable-2023-12-11/include -I/nix/store/krfgnf9izc65n5lh6x4z8bfbxv4jyrjp-glfw-3.4/include -I/nix/store/a3yqa0mhvwyvs0dj1lvqalmcaflq4myn-libffi-40-dev/include -I/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/include/python3.14 -c build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.c -o build/temp.macosx-14.0-x86_64-cpython-314/build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, struct __va_list_tag *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/f0pwm9l9vlqs7nqqydsc74d1grdmwbn7-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/f0pwm9l9vlqs7nqqydsc74d1grdmwbn7-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-x86_64-cpython-314/build/temp.macosx-14.0-x86_64-cpython-314/raylib._raylib_cffi.o -L/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib -o build/lib.macosx-14.0-x86_64-cpython-314/raylib/_raylib_cffi.cpython-314-darwin.so /nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/pzy0d7ki9nhps655iy4w1jd54nw2j5nc-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/2di6h0ns24lld4knilkxxrgpnk18jyy8-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.raylib-python-cffi
- python313Packages.raylib-python-cffi.dist
- python314Packages.raylib-python-cffi
- python314Packages.raylib-python-cffi.dist

  :white_check_mark: 3 packages built:

- raylib
- raylib-games
- snekim

---

Error logs: `aarch64-darwin`

python313Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/include -I/nix/store/l6aaian41pdchhhsij88fas4hgnzrscn-raygui/include -I/nix/store/280rcc8sjy1fbc8x7qnh52956h7bwjl5-physac-1.1-unstable-2023-12-11/include -I/nix/store/c674b00m93zlykmfxf6hg022jj0dfjkw-glfw-3.4/include -I/nix/store/cxh0i7j48mqd8xrf9x30flmbwh935pwz-libffi-40-dev/include -I/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/include/python3.13 -c build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/fy3qa8s8kzb7a6abzmyidzp1c8axz3s3-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/fy3qa8s8kzb7a6abzmyidzp1c8axz3s3-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-arm64-cpython-313/build/temp.macosx-14.0-arm64-cpython-313/raylib._raylib_cffi.o -L/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib -o build/lib.macosx-14.0-arm64-cpython-313/raylib/_raylib_cffi.cpython-313-darwin.so /nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.raylib-python-cffi
<pre>creating build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314
clang -fno-strict-overflow -Wsign-compare -Wunreachable-code -DNDEBUG -g -O3 -Wall -D_CFFI_NO_LIMITED_API -I/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/include -I/nix/store/l6aaian41pdchhhsij88fas4hgnzrscn-raygui/include -I/nix/store/280rcc8sjy1fbc8x7qnh52956h7bwjl5-physac-1.1-unstable-2023-12-11/include -I/nix/store/c674b00m93zlykmfxf6hg022jj0dfjkw-glfw-3.4/include -I/nix/store/cxh0i7j48mqd8xrf9x30flmbwh935pwz-libffi-40-dev/include -I/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/include/python3.14 -c build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c -o build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.o -Wno-error=incompatible-function-pointer-types -D_CFFI_NO_LIMITED_API
build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c:36697:23: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36697 |   SetTraceLogCallback(x0);
       |                       ^~
/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.c:36711:25: warning: incompatible function pointer types passing &#x27;void (*)(int, const char *, void *)&#x27; to parameter of type &#x27;TraceLogCallback&#x27; (aka &#x27;void (*)(int, const char *, char *)&#x27;) [-Wincompatible-function-pointer-types]
 36711 |   { SetTraceLogCallback(x0); }
       |                         ^~
/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/include/raylib.h:1104:49: note: passing argument to parameter &#x27;callback&#x27; here
 1104 | RLAPI void SetTraceLogCallback(TraceLogCallback callback);      // Set custom trace log
      |                                                 ^
2 warnings generated.
clang -bundle -undefined dynamic_lookup -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/fy3qa8s8kzb7a6abzmyidzp1c8axz3s3-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-40/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.6.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.51.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/fy3qa8s8kzb7a6abzmyidzp1c8axz3s3-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p1/lib build/temp.macosx-14.0-arm64-cpython-314/build/temp.macosx-14.0-arm64-cpython-314/raylib._raylib_cffi.o -L/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib -o build/lib.macosx-14.0-arm64-cpython-314/raylib/_raylib_cffi.cpython-314-darwin.so /nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/lib/libraylib.a -framework OpenGL -framework Cocoa -framework IOKit -framework CoreFoundation -framework CoreVideo
clang: error: no such file or directory: &#x27;/nix/store/qdj03njq8gjnyqyxyy4l1zq35vsvp3j2-raylib-5.5-unstable-2026-01-20/lib/libraylib.a&#x27;
error: command &#x27;/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
