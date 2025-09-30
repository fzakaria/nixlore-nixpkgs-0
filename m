From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.131.0 -> 1.138.0
Date: Tue, 30 Sep 2025 05:07:17 +0000
Message-ID: <447296.c3349996716@nixpkgs.nixlore.dev>
In-Reply-To: <447296@nixpkgs.nixlore.dev>
References: <447296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447296#issuecomment-3349996716
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447296`
Commit: [`4e9f69a8258b4701e29f4f596e5f9f3609cc5c5a`](https://github.com/NixOS/nixpkgs/commit/4e9f69a8258b4701e29f4f596e5f9f3609cc5c5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e9f69a8258b4701e29f4f596e5f9f3609cc5c5a..pull/447296/head))
Merge: [`bb0b21ad270150bb649b41f313f4bd6970de9d27`](https://github.com/NixOS/nixpkgs/commit/bb0b21ad270150bb649b41f313f4bd6970de9d27)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/18114863001

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447296-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  '
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447296-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  '
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447296-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/bjbwmp2s47hn2j93s14mw74fjm1djvcj-circt-1.132.0 \
  /nix/store/mih9rb6b3hq2wclf9l8y6n6wy7q1h72a-circt-1.132.0-dev \
  /nix/store/b091n99lpbm96c0amp1391nkkfrhm3jy-circt-1.132.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447296-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/y7a62cwnad8rhgpqlv5n5h7xyd1yfr94-circt-1.132.0 \
  /nix/store/2hczpspx5crhlhnkhj9ihbc30f6yryik-circt-1.132.0-dev \
  /nix/store/y6cczl6b1rwshpds7rbqw7ry1vqvy31i-circt-1.132.0-lib
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- circt
- circt.dev
- circt.lib

---

Error logs: `x86_64-linux`

circt
<pre>[465/1239] Linking CXX shared library lib/libCIRCTESI.so.22.0git
[466/1239] Creating library symlink lib/libCIRCTFIRRTL.so
[467/1239] Linking CXX shared library lib/libCIRCTFSM.so.22.0git
[468/1239] Building CXX object lib/Dialect/Debug/CMakeFiles/obj.CIRCTDebug.dir/DebugTypes.cpp.o
[469/1239] Building CXX object lib/Dialect/Datapath/CMakeFiles/obj.CIRCTDatapath.dir/DatapathOps.cpp.o
[470/1239] Building CXX object lib/Dialect/Debug/CMakeFiles/obj.CIRCTDebug.dir/DebugOps.cpp.o
[471/1239] Creating library symlink lib/libCIRCTSynth.so
[472/1239] Building CXX object lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o
FAILED: [code=1] lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o
/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/g++ -DCIRCT_INCLUDE_TESTS -DGTEST_HAS_RTTI=0 -D_GLIBCXX_USE_CXX11_ABI=1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/source/include -I/build/source/build/include -fno-exceptions -fno-rtti -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -Wimplicit-fallthrough -Wno-nonnull -Wno-class-memaccess -Wno-dangling-reference -Wno-redundant-move -Wno-pessimizing-move -Wno-array-bounds -Wno-stringop-overread -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wno-misleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -std=gnu++17  -fno-exceptions -funwind-tables -fno-rtti -MD -MT lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o -MF lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o.d -o lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o -c /build/source/lib/Dialect/Synth/Analysis/LongestPathAnalysis.cpp
In file included from /build/source/include/circt/Dialect/Synth/Analysis/LongestPathAnalysis.h:20,
                 from /build/source/lib/Dialect/Synth/Analysis/LongestPathAnalysis.cpp:31:
/build/source/include/circt/Conversion/CombToSynth.h:27:10: fatal error: circt/Conversion/Passes.h.inc: No such file or directory
   27 | #include &quot;circt/Conversion/Passes.h.inc&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[473/1239] Building CXX object lib/Dialect/Sim/CMakeFiles/obj.CIRCTSim.dir/SimTypes.cpp.o
[474/1239] Building CXX object lib/Dialect/Sim/CMakeFiles/obj.CIRCTSim.dir/SimDialect.cpp.o
[475/1239] Building CXX object lib/Dialect/Sim/CMakeFiles/obj.CIRCTSim.dir/SimOps.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- circt
- circt.dev
- circt.lib

---

Error logs: `aarch64-linux`

circt
<pre>[465/1239] Linking CXX shared library lib/libCIRCTESI.so.22.0git
[466/1239] Creating library symlink lib/libCIRCTFIRRTL.so
[467/1239] Linking CXX shared library lib/libCIRCTFSM.so.22.0git
[468/1239] Building CXX object lib/Dialect/Datapath/CMakeFiles/obj.CIRCTDatapath.dir/DatapathOps.cpp.o
[469/1239] Building CXX object lib/Dialect/Debug/CMakeFiles/obj.CIRCTDebug.dir/DebugTypes.cpp.o
[470/1239] Building CXX object lib/Dialect/Sim/CMakeFiles/obj.CIRCTSim.dir/SimTypes.cpp.o
[471/1239] Creating library symlink lib/libCIRCTSynth.so
[472/1239] Building CXX object lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o
FAILED: [code=1] lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o
/nix/store/hf8w753nxqwkc5y5kjx33fx8fxw2dczp-gcc-wrapper-14.3.0/bin/g++ -DCIRCT_INCLUDE_TESTS -DGTEST_HAS_RTTI=0 -D_GLIBCXX_USE_CXX11_ABI=1 -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D__STDC_LIMIT_MACROS -I/build/source/include -I/build/source/build/include -fno-exceptions -fno-rtti -fPIC -fno-semantic-interposition -fvisibility-inlines-hidden -Werror=date-time -Wall -Wextra -Wno-unused-parameter -Wwrite-strings -Wcast-qual -Wno-missing-field-initializers -Wimplicit-fallthrough -Wno-nonnull -Wno-class-memaccess -Wno-dangling-reference -Wno-redundant-move -Wno-pessimizing-move -Wno-array-bounds -Wno-stringop-overread -Wno-noexcept-type -Wdelete-non-virtual-dtor -Wsuggest-override -Wno-comment -Wno-misleading-indentation -Wctad-maybe-unsupported -fdiagnostics-color -ffunction-sections -fdata-sections -O3 -DNDEBUG -std=gnu++17  -fno-exceptions -funwind-tables -fno-rtti -MD -MT lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o -MF lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o.d -o lib/Dialect/Synth/Analysis/CMakeFiles/obj.CIRCTSynthAnalysis.dir/LongestPathAnalysis.cpp.o -c /build/source/lib/Dialect/Synth/Analysis/LongestPathAnalysis.cpp
In file included from /build/source/include/circt/Dialect/Synth/Analysis/LongestPathAnalysis.h:20,
                 from /build/source/lib/Dialect/Synth/Analysis/LongestPathAnalysis.cpp:31:
/build/source/include/circt/Conversion/CombToSynth.h:27:10: fatal error: circt/Conversion/Passes.h.inc: No such file or directory
   27 | #include &quot;circt/Conversion/Passes.h.inc&quot;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
[473/1239] Building CXX object lib/Dialect/Debug/CMakeFiles/obj.CIRCTDebug.dir/DebugOps.cpp.o
[474/1239] Building CXX object lib/Dialect/Sim/CMakeFiles/obj.CIRCTSim.dir/SimDialect.cpp.o
[475/1239] Building CXX object lib/Dialect/Sim/CMakeFiles/obj.CIRCTSim.dir/SimOps.cpp.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- circt
- circt.dev
- circt.lib
