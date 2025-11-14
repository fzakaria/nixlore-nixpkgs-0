From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinx-lv2-theme: 1.4.2 -> 1.4.6
Date: Fri, 14 Nov 2025 09:50:38 +0000
Message-ID: <461443.c3531884762@nixpkgs.nixlore.dev>
In-Reply-To: <461443@nixpkgs.nixlore.dev>
References: <461443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461443#issuecomment-3531884762
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461443`
Commit: `7552a73baad3cc61fca165c2771f074c7fe8f5e2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- ossia-score
- tenacity

  :white_check_mark: 13 packages built:

- ardour
- audacity
- ingen
- jalv
- jalv-qt
- lvtk
- pugl
- python312Packages.sphinx-lv2-theme
- python312Packages.sphinx-lv2-theme.dist
- python313Packages.sphinx-lv2-theme
- python313Packages.sphinx-lv2-theme.dist
- qtractor
- suil

---

Error logs: `x86_64-linux`

ossia-score
<pre>&quot;/nix/store/whqr7s7ljsjyrl42fpw2hq7dnpsfcpkx-clang-21.1.2/bin/clang-scan-deps&quot; -format=p1689 -- /nix/store/k2s6xfca52n25yb8b6f58i87kszp3m7g-clang-wrapper-21.1.2/bin/clang++ -DQT_DISABLE_DEPRECATED_BEFORE=0x0609ff -DQT_NO_KEYWORDS -I/build/source/build -I/build/source -isystem /build/source/3rdparty/DSPFilters/DSPFilters/include -isystem /build/source/3rdparty/libossia/3rdparty/nano-signal-slot -isystem /build/source/3rdparty/libossia/3rdparty/readerwriterqueue -isystem /build/source/3rdparty/magicitems/include -isystem /build/source/3rdparty/avendish/include -O3 -DNDEBUG -std=gnu++23 -fPIC -Wno-gnu-anonymous-struct -Wno-nested-anon-types -Wno-dtor-name -Wno-null-conversion -Wno-error=missing-exception-spec -Wno-sign-compare -fopenmp-simd -mcx16 -w -x c++ /build/source/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp -c -o CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp.o -resource-dir &quot;/nix/store/k2s6xfca52n25yb8b6f58i87kszp3m7g-clang-wrapper-21.1.2/resource-root&quot; -MT CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp.o.ddi -MD -MF CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp.o.ddi.d &gt; CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp.o.ddi.tmp &amp;&amp; mv CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp.o.ddi.tmp CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp.o.ddi
Error while scanning dependencies for /build/source/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp:
In file included from /build/source/3rdparty/DSPFilters/DSPFilters/source/Cascade.cpp:36:
/build/source/3rdparty/DSPFilters/DSPFilters/include/DspFilters/Common.h:48:10: fatal error: &#x27;stdlib.h&#x27; file not found
[15/2599] Scanning /build/source/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp for CXX dependencies
FAILED: [code=1] CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o.ddi
&quot;/nix/store/whqr7s7ljsjyrl42fpw2hq7dnpsfcpkx-clang-21.1.2/bin/clang-scan-deps&quot; -format=p1689 -- /nix/store/k2s6xfca52n25yb8b6f58i87kszp3m7g-clang-wrapper-21.1.2/bin/clang++ -DQT_DISABLE_DEPRECATED_BEFORE=0x0609ff -DQT_NO_KEYWORDS -I/build/source/build -I/build/source -isystem /build/source/3rdparty/DSPFilters/DSPFilters/include -isystem /build/source/3rdparty/libossia/3rdparty/nano-signal-slot -isystem /build/source/3rdparty/libossia/3rdparty/readerwriterqueue -isystem /build/source/3rdparty/magicitems/include -isystem /build/source/3rdparty/avendish/include -O3 -DNDEBUG -std=gnu++23 -fPIC -Wno-gnu-anonymous-struct -Wno-nested-anon-types -Wno-dtor-name -Wno-null-conversion -Wno-error=missing-exception-spec -Wno-sign-compare -fopenmp-simd -mcx16 -w -x c++ /build/source/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp -c -o CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o -resource-dir &quot;/nix/store/k2s6xfca52n25yb8b6f58i87kszp3m7g-clang-wrapper-21.1.2/resource-root&quot; -MT CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o.ddi -MD -MF CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o.ddi.d &gt; CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o.ddi.tmp &amp;&amp; mv CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o.ddi.tmp CMakeFiles/dspfilters.dir/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp.o.ddi
Error while scanning dependencies for /build/source/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp:
In file included from /build/source/3rdparty/DSPFilters/DSPFilters/source/Custom.cpp:36:
/build/source/3rdparty/DSPFilters/DSPFilters/include/DspFilters/Common.h:48:10: fatal error: &#x27;stdlib.h&#x27; file not found
[16/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/errmsg.c.o
[17/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/libpwm.c.o
[18/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/liblinux.c.o
[19/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/libgpio.c.o
[20/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/libadc.c.o
[21/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/libhidraw.c.o
[22/2599] Building C object CMakeFiles/simpleio.dir/3rdparty/libsimpleio/libsimpleio/libdac.c.o
[23/2599] Building CXX object 3rdparty/libossia/3rdparty/rnd/CMakeFiles/rnd.dir/Unity/unity_0_cxx.cxx.o
[24/2599] Building CXX object 3rdparty/libossia/3rdparty/libremidi/CMakeFiles/libremidi.dir/Unity/unity_0_cxx.cxx.o
ninja: build stopped: subcommand failed.</pre>

tenacity
<pre>
    Run Build Command(s): /nix/store/vxwqyks8zxk7j8dv7n2wcrm73r55f6fw-ninja-1.13.1/bin/ninja -v cmTC_9d780
    [1/2] /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc    -o CMakeFiles/cmTC_9d780.dir/testCCompiler.c.o -c /build/source/build/CMakeFiles/CMakeScratch/TryCompile-pdCwzX/testCCompiler.c
    [2/2] : &amp;&amp; /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc   CMakeFiles/cmTC_9d780.dir/testCCompiler.c.o -o cmTC_9d780   &amp;&amp; :
    FAILED: [code=1] cmTC_9d780
    : &amp;&amp; /nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc   CMakeFiles/cmTC_9d780.dir/testCCompiler.c.o -o cmTC_9d780   &amp;&amp; :
    /nix/store/asc30cdibhz4d82jv1bgaadfv529xqli-binutils-2.44/bin/ld: cannot find -lpostproc: No such file or directory
    collect2: error: ld returned 1 exit status
    ninja: build stopped: subcommand failed.

  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:182 (project)

-- Configuring incomplete, errors occurred!</pre>
