From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.tokenspeed-{mla,triton}: init
Date: Sat, 06 Jun 2026 11:37:31 +0000
Message-ID: <527879.c4638389773@nixpkgs.nixlore.dev>
In-Reply-To: <527879@nixpkgs.nixlore.dev>
References: <527879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527879#issuecomment-4638389773
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527879`
Commit: `5387185762a64e5e7f001bccb53baaf782e7dd33`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.tokenspeed-triton
- python313Packages.tokenspeed-triton-bin
- python314Packages.tokenspeed-triton
- python314Packages.tokenspeed-triton-bin
- tokenspeed-triton-llvm

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.tokenspeed-triton
- python313Packages.tokenspeed-triton-bin
- python314Packages.tokenspeed-triton
- python314Packages.tokenspeed-triton-bin
- tokenspeed-triton-llvm

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- tokenspeed-triton-llvm

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tokenspeed-triton-llvm

---

tokenspeed-triton-llvm
<pre>[ 58%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/StackSafetyAnalysis.cpp.o
[ 58%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/StructuralHash.cpp.o
[ 58%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/SyntheticCountsUtils.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TFLiteUtils.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TargetLibraryInfo.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TargetTransformInfo.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TensorSpec.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/Trace.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TrainingLogger.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TypeBasedAliasAnalysis.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/TypeMetadataUtils.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/UniformityAnalysis.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ScopedNoAliasAA.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ValueLattice.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ValueLatticeUtils.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/ValueTracking.cpp.o
[ 59%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/VectorUtils.cpp.o
[ 59%] Linking CXX static library ../libLLVMAnalysis.a
[ 59%] Built target LLVMAnalysis
make: *** [Makefile:156: all] Error 2</pre>

---

tokenspeed-triton-llvm
<pre>[ 85%] Built target MLIRTransformTuneExtension
[ 85%] Building CXX object tools/mlir/lib/Conversion/ArithToAMDGPU/CMakeFiles/obj.MLIRArithToAMDGPU.dir/ArithToAMDGPU.cpp.o
ld: can&#x27;t write to output file: ../../../../bin/clang-check, errno=28 for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [tools/clang/tools/clang-check/CMakeFiles/clang-check.dir/build.make:206: bin/clang-check] Error 1
make[1]: *** [CMakeFiles/Makefile2:239591: tools/clang/tools/clang-check/CMakeFiles/clang-check.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/BufferViewFlowOpInterfaceImpl.cpp.o
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/EmulateUnsupportedFloats.cpp.o
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/EmulateWideInt.cpp.o
[ 85%] Built target obj.MLIRSPIRVTarget
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/EmulateNarrowType.cpp.o
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/ExpandOps.cpp.o
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/IntRangeOptimizations.cpp.o
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/ReifyValueBounds.cpp.o
[ 85%] Built target obj.MLIRArithToAMDGPU
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/ShardingInterfaceImpl.cpp.o
[ 85%] Building CXX object tools/mlir/lib/Dialect/Arith/Transforms/CMakeFiles/obj.MLIRArithTransforms.dir/UnsignedWhenEquivalent.cpp.o
[ 85%] Built target obj.MLIRArithTransforms
make: *** [Makefile:156: all] Error 2</pre>
