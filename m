From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiec61850: 1.6.1 -> 1.6.2
Date: Sat, 25 Jul 2026 20:46:29 +0000
Message-ID: <545377.c5080511780@nixpkgs.nixlore.dev>
In-Reply-To: <545377@nixpkgs.nixlore.dev>
References: <545377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545377#issuecomment-5080511780
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545377`
Commit: `4d16122dfeb0a8428fc9e4a2206db84c7eca8a76`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- libiec61850

---

libiec61850
<pre>[ 79%] Linking C static library libiec61850.a
[ 79%] Linking C shared library libiec61850.dylib
[ 79%] Built target iec61850
[ 80%] Building C object examples/server_example_simple/CMakeFiles/server_example_simple.dir/server_example_simple.c.o
[ 80%] Built target iec61850-shared
[ 80%] Building C object examples/server_example_simple/CMakeFiles/server_example_simple.dir/static_model.c.o
[ 80%] Building C object examples/server_example_basic_io/CMakeFiles/server_example_basic_io.dir/server_example_basic_io.c.o
[ 80%] Linking C executable server_example_simple
[ 80%] Building C object examples/server_example_basic_io/CMakeFiles/server_example_basic_io.dir/static_model.c.o
ld: library not found for -lrt
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [examples/server_example_simple/CMakeFiles/server_example_simple.dir/build.make:118: examples/server_example_simple/server_example_simple] Error 1
make[1]: *** [CMakeFiles/Makefile2:1139: examples/server_example_simple/CMakeFiles/server_example_simple.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 80%] Linking C executable server_example_basic_io
ld: library not found for -lrt
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [examples/server_example_basic_io/CMakeFiles/server_example_basic_io.dir/build.make:118: examples/server_example_basic_io/server_example_basic_io] Error 1
make[1]: *** [CMakeFiles/Makefile2:1172: examples/server_example_basic_io/CMakeFiles/server_example_basic_io.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>
