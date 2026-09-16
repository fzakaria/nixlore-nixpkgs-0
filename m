From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.flang: fix failing builds for LLVM 22 & 23
Date: Wed, 16 Sep 2026 16:29:16 +0000
Message-ID: <551239.c5700924871@nixpkgs.nixlore.dev>
In-Reply-To: <551239@nixpkgs.nixlore.dev>
References: <551239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551239#issuecomment-5700924871
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551239`
Commit: `a7853072e2696e63d88c7e39eb5a15985f6d5de4`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- flang (flang_20, llvmPackages_20.flang)
- flang_22 (llvmPackages_22.flang)
- llvmPackages_20.flang-rt
- llvmPackages_22.flang-rt
- llvmPackages_22.flang-unwrapped

  :white_check_mark: 5 packages built:

- flang_21 (llvmPackages.flang, llvmPackages_21.flang)
- llvmPackages.flang-rt (llvmPackages_21.flang-rt)
- llvmPackages_23.flang
- llvmPackages_23.flang-rt
- llvmPackages_23.flang-unwrapped

---

llvmPackages_22.flang-unwrapped
<pre>[327/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/check-call.cpp.o
[328/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/check-cuda.cpp.o
[329/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-character.cpp.o
[330/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/check-do-forall.cpp.o
[331/429] Building CXX object lib/Parser/CMakeFiles/FortranParser.dir/Fortran-parsers.cpp.o
[332/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/resolve-directives.cpp.o
[333/429] Building CXX object lib/Frontend/CMakeFiles/flangFrontend.dir/FrontendActions.cpp.o
[334/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/check-expression.cpp.o
[335/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-complex.cpp.o
[336/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-logical.cpp.o
[337/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/expression.cpp.o
[338/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/check-omp-structure.cpp.o
[339/429] Building CXX object lib/Parser/CMakeFiles/FortranParser.dir/openmp-parsers.cpp.o
[340/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-real.cpp.o
[341/429] Building CXX object lib/Frontend/CMakeFiles/flangFrontend.dir/ParserActions.cpp.o
[342/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/resolve-names.cpp.o
[343/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/tools.cpp.o
[344/429] Building CXX object lib/Evaluate/CMakeFiles/FortranEvaluate.dir/fold-integer.cpp.o
[345/429] Building CXX object lib/Semantics/CMakeFiles/FortranSemantics.dir/check-omp-atomic.cpp.o
ninja: build stopped: subcommand failed.</pre>
