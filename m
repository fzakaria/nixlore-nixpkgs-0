From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.omnigres: unpin clang_18
Date: Fri, 21 Aug 2026 06:29:51 +0000
Message-ID: <554661.c5366047255@nixpkgs.nixlore.dev>
In-Reply-To: <554661@nixpkgs.nixlore.dev>
References: <554661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554661#issuecomment-5366047255
X-GitHub-Login: wolfgangwalther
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
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.omnigres

  :white_check_mark: 5 packages built:

- postgresql14Packages.omnigres
- postgresql15Packages.omnigres
- postgresql16Packages.omnigres
- postgresql17Packages.omnigres
- postgresqlPackages.omnigres (postgresql18Packages.omnigres)

---
### `aarch64-darwin`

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
<pre>copying build/lib/omni_python/log.py -&gt; build/bdist.linux-x86_64/wheel/./omni_python
running install_egg_info
Copying src/omni_python.egg-info to build/bdist.linux-x86_64/wheel/./omni_python-0.1.0-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/omni_python-0.1.0.dist-info/WHEEL
creating &#x27;/build/source/build/languages/python/omni_python/dist/.tmp-0hhacrun/omni_python-0.1.0-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;omni_python/__init__.py&#x27;
adding &#x27;omni_python/log.py&#x27;
adding &#x27;omni_python-0.1.0.dist-info/METADATA&#x27;
adding &#x27;omni_python-0.1.0.dist-info/WHEEL&#x27;
adding &#x27;omni_python-0.1.0.dist-info/top_level.txt&#x27;
adding &#x27;omni_python-0.1.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
[ 51%] Linking C static library libpcre2-8.a
Successfully built omni_http-0.1.0.tar.gz and omni_http-0.1.0-py3-none-any.whl
Successfully built omni_python-0.1.0.tar.gz and omni_python-0.1.0-py3-none-any.whl
[ 51%] Built target pcre2-8-static
[ 51%] Built target py_omni_python
[ 51%] Built target py_omni_http
make: *** [Makefile:146: all] Error 2</pre>

---

postgresql19Packages.omnigres
<pre>[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/frame.c.o
[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/hpack.c.o
[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/scheduler.c.o
[ 76%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/stream.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http2/http2_debug_state.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/frame.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/qpack.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/common.c.o
[ 78%] Building C object _deps/h2o-build/CMakeFiles/libh2o-evloop.dir/lib/http3/server.c.o
2 warnings generated.
[ 80%] Linking C executable h2o
[ 80%] Built target h2o
[ 80%] Linking C static library libh2o-evloop.a
[ 80%] Built target libh2o-evloop
4 warnings generated.
[ 80%] Linking CXX executable inja
[ 80%] Built target inja
[ 80%] Linking C static library libpcre2-8.a
[ 80%] Built target pcre2-8-static
make: *** [Makefile:146: all] Error 2</pre>

---

postgresql19Packages.omnigres
<pre>   50 |                                                                 boundParams);
      |                                                                            ^
In file included from /nix/var/nix/builds/nix-4742-1675976561/source/build/extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c:16:
/nix/var/nix/builds/nix-4742-1675976561/source/extensions/omni/extension.c:67:15: error: call to undeclared function &#x27;AllocateFile&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   67 |   if ((file = AllocateFile(filename, &quot;r&quot;)) == NULL) {
      |               ^
/nix/var/nix/builds/nix-4742-1675976561/source/extensions/omni/extension.c:67:13: error: incompatible integer to pointer conversion assigning to &#x27;FILE *&#x27; (aka &#x27;struct __sFILE *&#x27;) from &#x27;int&#x27; [-Wint-conversion]
   67 |   if ((file = AllocateFile(filename, &quot;r&quot;)) == NULL) {
      |             ^ ~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/var/nix/builds/nix-4742-1675976561/source/extensions/omni/extension.c:90:3: error: call to undeclared function &#x27;FreeFile&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   90 |   FreeFile(file);
      |   ^
6 errors generated.
make[2]: *** [extensions/omni/CMakeFiles/omni.dir/build.make:79: extensions/omni/CMakeFiles/omni.dir/Unity/unity_0_c.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2017: extensions/omni/CMakeFiles/omni.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[  6%] Building C object _deps/libfyaml-build/CMakeFiles/fyaml.dir/src/xxhash/xxhash.c.o
[  6%] Linking C static library libfyaml.a
[  6%] Built target fyaml
make: *** [Makefile:146: all] Error 2</pre>
