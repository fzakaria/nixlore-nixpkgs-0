From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_13: 13.3.1 -> 13.4.2
Date: Wed, 30 Sep 2026 15:00:29 +0000
Message-ID: <568658.c5913900786@nixpkgs.nixlore.dev>
In-Reply-To: <568658@nixpkgs.nixlore.dev>
References: <568658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568658#issuecomment-5913900786
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
10: fatal error: triton/Dialect/TritonGPU/IR/OpInterfaces.h.inc: No such file or directory
```
```
-- Generating done (2.7s)
CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    LLVM_ENABLE_WERROR


-- Build files have been written to: /build/source/build/cmake.linux-x86_64-cpython-3.14
creating symlink: /build/source/compile_commands.json -> /build/source/build/cmake.linux-x86_64-cpython-3.14/compile_commands.json
^M[0/442] Building Dialect.cpp.inc...^M[0/442] Building Dialect.h.inc...^M[0/442] Building Ops.cpp.inc...^M[0/442] Building Ops.h.inc...^M[0/442] >
FAILED: [code=1] third_party/nvidia/lib/NVGPUToLLVM/CMakeFiles/NVGPUToLLVM.dir/NVGPUToLLVMPass.cpp.o
/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/g++  -I/build/source/build/cmake.linux-x86_64-cpython-3.14/third_party/nvidia/l>
In file included from /build/source/include/triton/Dialect/TritonGPU/IR/Attributes.h:6,
                 from /build/source/include/triton/Dialect/TritonGPU/IR/Dialect.h:11,
                 from /build/source/include/triton/Conversion/MLIRTypes.h:5,
                 from /build/source/include/triton/Conversion/TritonGPUToLLVM/TargetInfoBase.h:4,
                 from /build/source/include/triton/Conversion/TritonGPUToLLVM/Utility.h:7,
                 from /build/source/third_party/nvidia/lib/TritonNVIDIAGPUToLLVM/Utility.h:8,
                 from /build/source/third_party/nvidia/lib/NVGPUToLLVM/NVGPUToLLVMPass.cpp:11:
/build/source/include/triton/Dialect/TritonGPU/IR/TritonGPUInterfaces.h:10:10: fatal error: triton/Dialect/TritonGPU/IR/OpInterfaces.h.inc: No suc>
   10 | #include "triton/Dialect/TritonGPU/IR/OpInterfaces.h.inc"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
^M[149/442] Building CXX object lib/Dialect/Triton/IR/CMakeFiles/TritonIR.dir/Traits.cpp.o
FAILED: [code=1] lib/Dialect/Triton/IR/CMakeFiles/TritonIR.dir/Traits.cpp.o
/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/g++  -I/build/source/build/cmake.linux-x86_64-cpython-3.14/lib/Dialect/Triton/I>
In file included from /build/source/include/triton/Dialect/TritonGPU/IR/Attributes.h:6,
                 from /build/source/include/triton/Dialect/TritonGPU/IR/Types.h:7,
                 from /build/source/lib/Dialect/Triton/IR/Traits.cpp:9:
/build/source/include/triton/Dialect/TritonGPU/IR/TritonGPUInterfaces.h:10:10: fatal error: triton/Dialect/TritonGPU/IR/OpInterfaces.h.inc: No suc>
   10 | #include "triton/Dialect/TritonGPU/IR/OpInterfaces.h.inc"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
