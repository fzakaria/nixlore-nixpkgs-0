From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: unpin clang_18
Date: Thu, 20 Aug 2026 12:47:03 +0000
Message-ID: <554661.c5356082781@nixpkgs.nixlore.dev>
In-Reply-To: <554661@nixpkgs.nixlore.dev>
References: <554661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554661#issuecomment-5356082781
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554661`
Commit: `256bd460bcf43a3d1b680edfab84679a7789c8eb`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.omnigres

  :white_check_mark: 5 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresql17Packages.omnigres
- postgresqlPackages.omnigres (postgresql18Packages.omnigres)

---

postgresql19Packages.omnigres
<pre>[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/hpack.c.o
[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/frame.c.o
[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/scheduler.c.o
[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/stream.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/http2_debug_state.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/frame.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/qpack.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/common.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/server.c.o
2 warnings generated.
[ 78%] Linking C static library libh2o-evloop.a
[ 78%] Built target libh2o-evloop
[ 78%] Linking C executable h2o
[ 78%] Built target h2o
[ 78%] Linking C static library libpcre2-8.a
[ 78%] Built target pcre2-8-static
4 warnings generated.
[ 78%] Linking CXX executable inja
[ 78%] Built target inja
make: *** [Makefile:146: all] Error 2</pre>
