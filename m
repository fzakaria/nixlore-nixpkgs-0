From: "ojsef39" <ojsef39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang: not pulled from cache using nixos-unstable instead of nixpks-unstable
Date: Fri, 05 Sep 2025 08:15:21 +0000
Message-ID: <440352.c3257478132@nixpkgs.nixlore.dev>
In-Reply-To: <440352@nixpkgs.nixlore.dev>
References: <440352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440352#issuecomment-3257478132
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i'm not sure based off of those logs alone. if you have more that would help

Here is the full output of the latest try:

Details
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6jxd9vhc1q35pn8nbcxl3l8bnwnpivbl-compiler-rt-src-19.1.7
source root is compiler-rt-src-19.1.7/compiler-rt
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/qvyl9jgm1a1mlix44qbsgrd1ipwciamk-X86-support-extension.patch
patching file lib/builtins/CMakeLists.txt
Hunk #1 succeeded at 377 (offset 29 lines).
Hunk #2 succeeded at 847 with fuzz 2 (offset 120 lines).
applying patch /nix/store/iy4wp1wspv98nl2hlqn2w7y5pghfl9jh-normalize-var.patch
patching file cmake/Modules/CompilerRTUtils.cmake
Hunk #1 succeeded at 337 (offset 9 lines).
applying patch /nix/store/8mvcwn96881p7v9zgjgl6n37128ppfig-armv6-no-ldrexd-strexd.patch
patching file lib/builtins/arm/sync_fetch_and_add_8.S
patching file lib/builtins/arm/sync_fetch_and_and_8.S
patching file lib/builtins/arm/sync_fetch_and_max_8.S
patching file lib/builtins/arm/sync_fetch_and_min_8.S
patching file lib/builtins/arm/sync_fetch_and_nand_8.S
patching file lib/builtins/arm/sync_fetch_and_or_8.S
patching file lib/builtins/arm/sync_fetch_and_sub_8.S
patching file lib/builtins/arm/sync_fetch_and_umax_8.S
patching file lib/builtins/arm/sync_fetch_and_umin_8.S
patching file lib/builtins/arm/sync_fetch_and_xor_8.S
applying patch /nix/store/j9lspxnlbkrcskxpxg7q6nb74wnn6v2b-darwin-plistbuddy-workaround.patch
patching file cmake/builtin-config-ix.cmake
Hunk #1 succeeded at 125 with fuzz 1 (offset 28 lines).
applying patch /nix/store/msf66qwbdwxl660wpd823crbf2jgf6m8-armv6-scudo-libatomic.patch
patching file lib/scudo/standalone/CMakeLists.txt
patching file lib/scudo/standalone/tests/CMakeLists.txt
applying patch /nix/store/qsmciwznqhpf34bia5wzamgbxglvlicw-14ae0a660a38e1feb151928a14f35ff0f4487351.patch
patching file cmake/Modules/AddCompilerRT.cmake
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/share/doc/CompilerRT -DCMAKE_INSTALL_INFODIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/9qa1xkrrnhgz7ykzb35x3pysp67irsn5-compiler-rt-19.1.7-dev/include -DCMAKE_INSTALL_SBINDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/strip -DCMAKE_RANLIB=/nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ranlib -DCMAKE_AR=/nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/wm3fcyfkvm6x586x9x7vqzdj353mq8fs-compiler-rt-19.1.7 -DCOMPILER_RT_DEFAULT_TARGET_ONLY:BOOL=TRUE -DCMAKE_C_COMPILER_TARGET:STRING=arm64-apple-darwin -DCMAKE_ASM_COMPILER_TARGET:STRING=arm64-apple-darwin -DCOMPILER_RT_BUILD_SANITIZERS:BOOL=FALSE -DCOMPILER_RT_BUILD_XRAY:BOOL=FALSE -DCOMPILER_RT_BUILD_LIBFUZZER:BOOL=FALSE -DCOMPILER_RT_BUILD_MEMPROF:BOOL=FALSE -DCOMPILER_RT_BUILD_ORC:BOOL=FALSE -DCOMPILER_RT_BUILD_PROFILE:BOOL=FALSE -DCMAKE_C_COMPILER_WORKS:BOOL=TRUE -DCOMPILER_RT_BAREMETAL_BUILD:BOOL=TRUE -DCMAKE_SIZEOF_VOID_P:STRING=8 -DCMAKE_CXX_COMPILER_WORKS:BOOL=TRUE -DCMAKE_C_FLAGS:STRING=-nodefaultlibs -DCMAKE_LIPO:STRING=/nix/store/ic2zmk95423b27zbcbhc1s2awaf8v9aw-cctools-binutils-darwin-1010.6/bin/lipo -DCOMPILER_RT_HAS_G_FLAG:BOOL=TRUE -DDARWIN_osx_ARCHS:STRING=arm64 -DDARWIN_osx_BUILTIN_ARCHS:STRING=arm64 -DSANITIZER_MIN_OSX_VERSION:STRING=11.3 -DCOMPILER_RT_ENABLE_IOS:BOOL=FALSE -DCOMPILER_RT_BUILD_CTX_PROFILE:BOOL=FALSE -DDARWIN_macosx_CACHED_SYSROOT=/nix/store/78h3q0cmnim212x877qiyah06nha2rr4-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -DDARWIN_macosx_OVERRIDE_SDK_VERSION=11.3
[0mCMake Deprecation Warning at /nix/var/nix/builds/nix-build-compiler-rt-19.1.7.drv-98443-3384846382/compiler-rt-src-19.1.7/cmake/Modules/CMakePolicy.cmake:6 (cmake_policy):
  The OLD behavior for policy CMP0114 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.
Call Stack (most recent call first):
  CMakeLists.txt:12 (include)

[0m
[0mCMake Deprecation Warning at /nix/var/nix/builds/nix-build-compiler-rt-19.1.7.drv-98443-3384846382/compiler-rt-src-19.1.7/cmake/Modules/CMakePolicy.cmake:11 (cmake_policy):
  The OLD behavior for policy CMP0116 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.
Call Stack (most recent call first):
  CMakeLists.txt:12 (include)

[0m
-- The C compiler identification is Clang 19.1.7
-- The CXX compiler identification is Clang 19.1.7
-- The ASM compiler identification is Clang with GNU-like command-line
-- Found assembler: /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/clang
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - failed
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - failed
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Looking for unwind.h
-- Looking for unwind.h - not found
-- Looking for rpc/xdr.h
-- Looking for rpc/xdr.h - not found
[33mCMake Warning at cmake/base-config-ix.cmake:130 (message):
  Detected OSX_SYSROOT does not exist
Call Stack (most recent call first):
  CMakeLists.txt:37 (include)

[0m
-- Checking DARWIN_iphoneos_SYSROOT - ''
[33mCMake Warning at cmake/base-config-ix.cmake:152 (message):
  iOS SDK not found! Building compiler-rt without iOS support.
Call Stack (most recent call first):
  CMakeLists.txt:37 (include)

[0m
-- Performing Test COMPILER_RT_HAS_NO_DEFAULT_CONFIG_FLAG
-- Performing Test COMPILER_RT_HAS_NO_DEFAULT_CONFIG_FLAG - Failed
[33mCMake Warning at cmake/Modules/CompilerRTUtils.cmake:307 (message):
  LLVM source tree not found at
  "/nix/var/nix/builds/nix-build-compiler-rt-19.1.7.drv-98443-3384846382/compiler-rt-src-19.1.7/llvm".
  You are not using the monorepo layout.  This configuration is DEPRECATED.
Call Stack (most recent call first):
  CMakeLists.txt:105 (load_llvm_config)

[0m
-- Could NOT find FFI (missing: FFI_LIBRARIES HAVE_FFI_CALL) 
-- Found ZLIB: /nix/store/9486c8ypsl5zhy7qki2dqa3gs417jg8w-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR) 
[33mCMake Warning at cmake/Modules/CompilerRTUtils.cmake:335 (message):
  LLVMTestingSupport not found in LLVM_AVAILABLE_LIBS
Call Stack (most recent call first):
  CMakeLists.txt:105 (load_llvm_config)

[0m
-- LLVM_MAIN_SRC_DIR: "/nix/var/nix/builds/nix-build-compiler-rt-19.1.7.drv-98443-3384846382/compiler-rt-src-19.1.7/llvm"
[33mCMake Warning at cmake/Modules/CompilerRTUtils.cmake:348 (message):
  LLVM_MAIN_SRC_DIR
  (/nix/var/nix/builds/nix-build-compiler-rt-19.1.7.drv-98443-3384846382/compiler-rt-src-19.1.7/llvm)
  does not exist.  You can override the inferred path by adding
  `-DLLVM_MAIN_SRC_DIR=<path_to_llvm_src>` to your CMake invocation where
  `<path_to_llvm_src>` is the path to the `llvm` directory in the
  `llvm-project` repo.  This will be treated as error in the future.
Call Stack (most recent call first):
  CMakeLists.txt:105 (load_llvm_config)

[0m
-- Found Python3: /nix/store/46j3wkaj3d5383viwcq849hq3fljx46n-python3-3.13.6/bin/python3.13 (found version "3.13.6") found components: Interpreter
-- cmake c compiler target: arm64-apple-darwin
-- Linker detection: Apple
-- Performing Test LLVM_LINKER_SUPPORTS_NO_EXPORTED_SYMBOLS
-- Performing Test LLVM_LINKER_SUPPORTS_NO_EXPORTED_SYMBOLS - Failed
-- Performing Test LLVM_LINKER_SUPPORTS_NO_WARN_DUPLICATE_LIBRARIES
-- Performing Test LLVM_LINKER_SUPPORTS_NO_WARN_DUPLICATE_LIBRARIES - Failed
-- Performing Test CXX_SUPPORTS_UNWINDLIB_NONE_FLAG
-- Performing Test CXX_SUPPORTS_UNWINDLIB_NONE_FLAG - Failed
-- Looking for fopen in c
-- Looking for fopen in c - found
-- Looking for __gcc_personality_v0 in gcc_s
-- Looking for __gcc_personality_v0 in gcc_s - not found
-- Performing Test C_SUPPORTS_NODEFAULTLIBS_FLAG
-- Performing Test C_SUPPORTS_NODEFAULTLIBS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FFREESTANDING_FLAG
-- Performing Test COMPILER_RT_HAS_FFREESTANDING_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_OMIT_FRAME_POINTER_FLAG
-- Performing Test COMPILER_RT_HAS_OMIT_FRAME_POINTER_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_STD_C11_FLAG
-- Performing Test COMPILER_RT_HAS_STD_C11_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FCF_PROTECTION_FLAG
-- Performing Test COMPILER_RT_HAS_FCF_PROTECTION_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FPIC_FLAG
-- Performing Test COMPILER_RT_HAS_FPIC_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FPIE_FLAG
-- Performing Test COMPILER_RT_HAS_FPIE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_BUILTIN_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_BUILTIN_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_EXCEPTIONS_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_EXCEPTIONS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FOMIT_FRAME_POINTER_FLAG
-- Performing Test COMPILER_RT_HAS_FOMIT_FRAME_POINTER_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FUNWIND_TABLES_FLAG
-- Performing Test COMPILER_RT_HAS_FUNWIND_TABLES_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_STACK_PROTECTOR_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_STACK_PROTECTOR_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_SANITIZE_SAFE_STACK_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_SANITIZE_SAFE_STACK_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_HIDDEN_FLAG
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_HIDDEN_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FRTTI_FLAG
-- Performing Test COMPILER_RT_HAS_FRTTI_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_RTTI_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_RTTI_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_FUNCTION_SECTIONS_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_FUNCTION_SECTIONS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FTLS_MODEL_INITIAL_EXEC
-- Performing Test COMPILER_RT_HAS_FTLS_MODEL_INITIAL_EXEC - Failed
-- Performing Test COMPILER_RT_HAS_FNO_LTO_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_LTO_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_PROFILE_GENERATE_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_PROFILE_GENERATE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_PROFILE_INSTR_GENERATE_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_PROFILE_INSTR_GENERATE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_PROFILE_INSTR_USE_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_PROFILE_INSTR_USE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_COVERAGE_MAPPING_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_COVERAGE_MAPPING_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_MCRC32_FLAG
-- Performing Test COMPILER_RT_HAS_MCRC32_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_MSSE4_2_FLAG
-- Performing Test COMPILER_RT_HAS_MSSE4_2_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SYSROOT_FLAG
-- Performing Test COMPILER_RT_HAS_SYSROOT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_MCRC_FLAG
-- Performing Test COMPILER_RT_HAS_MCRC_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FNO_PARTIAL_INLINING_FLAG
-- Performing Test COMPILER_RT_HAS_FNO_PARTIAL_INLINING_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_TRIVIAL_AUTO_INIT
-- Performing Test COMPILER_RT_HAS_TRIVIAL_AUTO_INIT - Failed
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test COMPILER_RT_HAS_FVISIBILITY_INLINES_HIDDEN_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_GR_FLAG
-- Performing Test COMPILER_RT_HAS_GR_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_GS_FLAG
-- Performing Test COMPILER_RT_HAS_GS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_MT_FLAG
-- Performing Test COMPILER_RT_HAS_MT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_Oy_FLAG
-- Performing Test COMPILER_RT_HAS_Oy_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_GLINE_TABLES_ONLY_FLAG
-- Performing Test COMPILER_RT_HAS_GLINE_TABLES_ONLY_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_Zi_FLAG
-- Performing Test COMPILER_RT_HAS_Zi_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WALL_FLAG
-- Performing Test COMPILER_RT_HAS_WALL_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WERROR_FLAG
-- Performing Test COMPILER_RT_HAS_WERROR_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WFRAME_LARGER_THAN_FLAG
-- Performing Test COMPILER_RT_HAS_WFRAME_LARGER_THAN_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WGLOBAL_CONSTRUCTORS_FLAG
-- Performing Test COMPILER_RT_HAS_WGLOBAL_CONSTRUCTORS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WC99_EXTENSIONS_FLAG
-- Performing Test COMPILER_RT_HAS_WC99_EXTENSIONS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WGNU_FLAG
-- Performing Test COMPILER_RT_HAS_WGNU_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WGNU_ANONYMOUS_STRUCT_FLAG
-- Performing Test COMPILER_RT_HAS_WGNU_ANONYMOUS_STRUCT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WVARIADIC_MACROS_FLAG
-- Performing Test COMPILER_RT_HAS_WVARIADIC_MACROS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WUNUSED_PARAMETER_FLAG
-- Performing Test COMPILER_RT_HAS_WUNUSED_PARAMETER_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WCOVERED_SWITCH_DEFAULT_FLAG
-- Performing Test COMPILER_RT_HAS_WCOVERED_SWITCH_DEFAULT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WSUGGEST_OVERRIDE_FLAG
-- Performing Test COMPILER_RT_HAS_WSUGGEST_OVERRIDE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WTHREAD_SAFETY_FLAG
-- Performing Test COMPILER_RT_HAS_WTHREAD_SAFETY_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WTHREAD_SAFETY_REFERENCE_FLAG
-- Performing Test COMPILER_RT_HAS_WTHREAD_SAFETY_REFERENCE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WTHREAD_SAFETY_BETA_FLAG
-- Performing Test COMPILER_RT_HAS_WTHREAD_SAFETY_BETA_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WNO_PEDANTIC
-- Performing Test COMPILER_RT_HAS_WNO_PEDANTIC - Failed
-- Performing Test COMPILER_RT_HAS_WNO_FORMAT
-- Performing Test COMPILER_RT_HAS_WNO_FORMAT - Failed
-- Performing Test COMPILER_RT_HAS_WNO_FORMAT_PEDANTIC
-- Performing Test COMPILER_RT_HAS_WNO_FORMAT_PEDANTIC - Failed
-- Performing Test COMPILER_RT_HAS_EXTERNAL_FLAG
-- Performing Test COMPILER_RT_HAS_EXTERNAL_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_W4_FLAG
-- Performing Test COMPILER_RT_HAS_W4_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WX_FLAG
-- Performing Test COMPILER_RT_HAS_WX_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4146_FLAG
-- Performing Test COMPILER_RT_HAS_WD4146_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4206_FLAG
-- Performing Test COMPILER_RT_HAS_WD4206_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4291_FLAG
-- Performing Test COMPILER_RT_HAS_WD4291_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4221_FLAG
-- Performing Test COMPILER_RT_HAS_WD4221_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4391_FLAG
-- Performing Test COMPILER_RT_HAS_WD4391_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4722_FLAG
-- Performing Test COMPILER_RT_HAS_WD4722_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_WD4800_FLAG
-- Performing Test COMPILER_RT_HAS_WD4800_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_ARRAY_BOUNDS_FLAG
-- Performing Test COMPILER_RT_HAS_ARRAY_BOUNDS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_UNINITIALIZED_FLAG
-- Performing Test COMPILER_RT_HAS_UNINITIALIZED_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SHADOW_FLAG
-- Performing Test COMPILER_RT_HAS_SHADOW_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_EMPTY_BODY_FLAG
-- Performing Test COMPILER_RT_HAS_EMPTY_BODY_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SIZEOF_POINTER_MEMACCESS_FLAG
-- Performing Test COMPILER_RT_HAS_SIZEOF_POINTER_MEMACCESS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SIZEOF_ARRAY_ARGUMENT_FLAG
-- Performing Test COMPILER_RT_HAS_SIZEOF_ARRAY_ARGUMENT_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SUSPICIOUS_MEMACCESS_FLAG
-- Performing Test COMPILER_RT_HAS_SUSPICIOUS_MEMACCESS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_BUILTIN_MEMCPY_CHK_SIZE_FLAG
-- Performing Test COMPILER_RT_HAS_BUILTIN_MEMCPY_CHK_SIZE_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_ARRAY_BOUNDS_POINTER_ARITHMETIC_FLAG
-- Performing Test COMPILER_RT_HAS_ARRAY_BOUNDS_POINTER_ARITHMETIC_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_RETURN_STACK_ADDRESS_FLAG
-- Performing Test COMPILER_RT_HAS_RETURN_STACK_ADDRESS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SIZEOF_ARRAY_DECAY_FLAG
-- Performing Test COMPILER_RT_HAS_SIZEOF_ARRAY_DECAY_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_FORMAT_INSUFFICIENT_ARGS_FLAG
-- Performing Test COMPILER_RT_HAS_FORMAT_INSUFFICIENT_ARGS_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_BUILTIN_FORMAL_SECURITY_FLAG
-- Performing Test COMPILER_RT_HAS_BUILTIN_FORMAL_SECURITY_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SIZEOF_ARRAY_DIV_FLAG
-- Performing Test COMPILER_RT_HAS_SIZEOF_ARRAY_DIV_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_SIZEOF_POINTER_DIV_FLAG
-- Performing Test COMPILER_RT_HAS_SIZEOF_POINTER_DIV_FLAG - Failed
-- Looking for __func__
-- Looking for __func__ - not found
-- Performing Test COMPILER_RT_HAS_NOSTDINCXX_FLAG
-- Performing Test COMPILER_RT_HAS_NOSTDINCXX_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_NOSTDLIBXX_FLAG
-- Performing Test COMPILER_RT_HAS_NOSTDLIBXX_FLAG - Failed
-- Looking for include file sys/auxv.h
-- Looking for include file sys/auxv.h - not found
-- Looking for __atomic_load_8 in atomic
-- Looking for __atomic_load_8 in atomic - not found
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for shm_open in rt
-- Looking for shm_open in rt - not found
-- Looking for pow in m
-- Looking for pow in m - found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Looking for backtrace in execinfo
-- Looking for backtrace in execinfo - not found
-- Looking for __cxa_throw in c++
-- Looking for __cxa_throw in c++ - not found
-- Looking for __cxa_throw in stdc++
-- Looking for __cxa_throw in stdc++ - not found
-- Performing Test COMPILER_RT_HAS_Z_TEXT
-- Performing Test COMPILER_RT_HAS_Z_TEXT - Failed
-- Performing Test COMPILER_RT_HAS_FUSE_LD_LLD_FLAG
-- Performing Test COMPILER_RT_HAS_FUSE_LD_LLD_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_VERSION_SCRIPT
-- Performing Test COMPILER_RT_HAS_VERSION_SCRIPT - Failed
-- Checking DARWIN_iphonesimulator_SYSROOT - ''
-- Checking DARWIN_iphoneos_SYSROOT - ''
-- Checking DARWIN_watchsimulator_SYSROOT - ''
-- Checking DARWIN_watchos_SYSROOT - ''
-- Checking DARWIN_appletvsimulator_SYSROOT - ''
-- Checking DARWIN_appletvos_SYSROOT - ''
-- Performing Test COMPILER_RT_HAS_APP_EXTENSION
-- Performing Test COMPILER_RT_HAS_APP_EXTENSION - Failed
-- Got ld supported ARCHES: i386 x86_64 x86_64h armv6 armv7 armv7s armv7m armv7k arm64 arm64e arm64_32
-- Toolchain supported arches: i386;x86_64;x86_64h;armv6;armv7;armv7s;armv7m;armv7k;arm64;arm64e;arm64_32
-- Using cached valid architectures for osx.
-- OSX supported arches: arm64
-- Compiler-RT supported architectures: arm64
-- Host linker version: 954.16
-- Performing Test COMPILER_RT_HAS_VISIBILITY_HIDDEN_FLAG
-- Performing Test COMPILER_RT_HAS_VISIBILITY_HIDDEN_FLAG - Success
-- Performing Test COMPILER_RT_HAS_XRAY_COMPILER_FLAG
-- Performing Test COMPILER_RT_HAS_XRAY_COMPILER_FLAG - Success
-- Performing Test COMPILER_RT_HAS_NOGPULIB_FLAG
-- Performing Test COMPILER_RT_HAS_NOGPULIB_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FLTO_FLAG
-- Performing Test COMPILER_RT_HAS_FLTO_FLAG - Success
-- Performing Test COMPILER_RT_HAS_FCONVERGENT_FUNCTIONS_FLAG
-- Performing Test COMPILER_RT_HAS_FCONVERGENT_FUNCTIONS_FLAG - Success
-- Performing Test COMPILER_RT_HAS_CODE_OBJECT_VERSION_FLAG
-- Performing Test COMPILER_RT_HAS_CODE_OBJECT_VERSION_FLAG - Success
-- Performing Test COMPILER_RT_HAS_WBUILTIN_DECLARATION_MISMATCH_FLAG
-- Performing Test COMPILER_RT_HAS_WBUILTIN_DECLARATION_MISMATCH_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_ZL_FLAG
-- Performing Test COMPILER_RT_HAS_ZL_FLAG - Failed
-- Performing Test COMPILER_RT_HAS_ATOMIC_KEYWORD
-- Performing Test COMPILER_RT_HAS_ATOMIC_KEYWORD - Success
-- Performing Test COMPILER_RT_HAS_ASM_LSE
-- Performing Test COMPILER_RT_HAS_ASM_LSE - Success
-- Performing Test COMPILER_RT_HAS_AARCH64_SME
-- Performing Test COMPILER_RT_HAS_AARCH64_SME - Success
-- Checking DARWIN_iphonesimulator_SYSROOT - ''
-- Checking DARWIN_iphoneos_SYSROOT - ''
-- Checking DARWIN_watchsimulator_SYSROOT - ''
-- Checking DARWIN_watchos_SYSROOT - ''
-- Checking DARWIN_appletvsimulator_SYSROOT - ''
-- Checking DARWIN_appletvos_SYSROOT - ''
-- Checking DARWIN_xrsimulator_SYSROOT - ''
-- Checking DARWIN_xros_SYSROOT - ''
-- Using cached valid architectures for osx.
-- OSX supported builtin arches: arm64
-- Builtin supported architectures: arm64
[33mCMake Warning at lib/builtins/CMakeLists.txt:586 (message):
  AArch64 SME ABI routines require '-fno-builtin'

[0m
-- AArch64 SME ABI routines disabled
[33mCMake Warning at cmake/Modules/CompilerRTDarwinUtils.cmake:48 (message):
  Overriding macosx SDK version to 11.3
Call Stack (most recent call first):
  cmake/Modules/CompilerRTDarwinUtils.cmake:427 (find_darwin_sdk_version)
  lib/builtins/CMakeLists.txt:789 (darwin_add_builtin_libraries)

[0m
-- Performing Test COMPILER_RT_HAS_arm64_FLOAT16
-- Performing Test COMPILER_RT_HAS_arm64_FLOAT16 - Failed
-- Performing Test COMPILER_RT_HAS_arm64_BFLOAT16
-- Performing Test COMPILER_RT_HAS_arm64_BFLOAT16 - Failed
-- For osx_arm64 builtins preferring aarch64/fp_mode.c to fp_mode.c
-- For cc_kext_osx_arm64 builtins preferring aarch64/fp_mode.c to fp_mode.c
-- Configuring done (17.2s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /nix/var/nix/builds/nix-build-compiler-rt-19.1.7.drv-98443-3384846382/compiler-rt-src-19.1.7/compiler-rt/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j11
[1/677] Generating outline_atomic_helpers.dir/outline_atomic_cas1_1.S
[2/677] Generating outline_atomic_helpers.dir/outline_atomic_cas1_2.S
[3/677] Generating outline_atomic_helpers.dir/outline_atomic_cas1_5.S
[4/677] Generating outline_atomic_helpers.dir/outline_atomic_cas2_1.S
[5/677] Generating outline_atomic_helpers.dir/outline_atomic_cas2_2.S
[6/677] Generating outline_atomic_helpers.dir/outline_atomic_cas1_3.S
[7/677] Generating outline_atomic_helpers.dir/outline_atomic_cas2_4.S
[8/677] Generating outline_atomic_helpers.dir/outline_atomic_cas4_1.S
[9/677] Generating outline_atomic_helpers.dir/outline_atomic_cas1_4.S
[10/677] Generating outline_atomic_helpers.dir/outline_atomic_cas2_5.S
[11/677] Generating outline_atomic_helpers.dir/outline_atomic_cas2_3.S
[12/677] Generating outline_atomic_helpers.dir/outline_atomic_cas4_3.S
[13/677] Generating outline_atomic_helpers.dir/outline_atomic_cas4_5.S
[14/677] Generating outline_atomic_helpers.dir/outline_atomic_cas4_4.S
[15/677] Generating outline_atomic_helpers.dir/outline_atomic_cas8_5.S
[16/677] Generating outline_atomic_helpers.dir/outline_atomic_cas4_2.S
[17/677] Generating outline_atomic_helpers.dir/outline_atomic_cas8_1.S
[18/677] Generating outline_atomic_helpers.dir/outline_atomic_cas8_4.S
[19/677] Generating outline_atomic_helpers.dir/outline_atomic_cas8_2.S
[20/677] Generating outline_atomic_helpers.dir/outline_atomic_cas8_3.S
[21/677] Generating outline_atomic_helpers.dir/outline_atomic_cas16_1.S
[22/677] Generating outline_atomic_helpers.dir/outline_atomic_cas16_2.S
[23/677] Generating outline_atomic_helpers.dir/outline_atomic_cas16_3.S
[24/677] Generating outline_atomic_helpers.dir/outline_atomic_cas16_5.S
[25/677] Generating outline_atomic_helpers.dir/outline_atomic_cas16_4.S
[26/677] Generating outline_atomic_helpers.dir/outline_atomic_swp1_2.S
[27/677] Generating outline_atomic_helpers.dir/outline_atomic_swp1_3.S
[28/677] Generating outline_atomic_helpers.dir/outline_atomic_swp1_1.S
[29/677] Generating outline_atomic_helpers.dir/outline_atomic_swp1_4.S
[30/677] Generating outline_atomic_helpers.dir/outline_atomic_swp2_1.S
[31/677] Generating outline_atomic_helpers.dir/outline_atomic_swp1_5.S
[32/677] Generating outline_atomic_helpers.dir/outline_atomic_swp2_3.S
[33/677] Generating outline_atomic_helpers.dir/outline_atomic_swp2_2.S
[34/677] Generating outline_atomic_helpers.dir/outline_atomic_swp2_5.S
[35/677] Generating outline_atomic_helpers.dir/outline_atomic_swp4_1.S
[36/677] Generating outline_atomic_helpers.dir/outline_atomic_swp4_2.S
[37/677] Generating outline_atomic_helpers.dir/outline_atomic_swp2_4.S
[38/677] Generating outline_atomic_helpers.dir/outline_atomic_swp4_3.S
[39/677] Generating outline_atomic_helpers.dir/outline_atomic_swp4_4.S
[40/677] Generating outline_atomic_helpers.dir/outline_atomic_swp4_5.S
[41/677] Generating outline_atomic_helpers.dir/outline_atomic_swp8_1.S
[42/677] Generating outline_atomic_helpers.dir/outline_atomic_swp8_2.S
[43/677] Generating outline_atomic_helpers.dir/outline_atomic_swp8_3.S
[44/677] Generating outline_atomic_helpers.dir/outline_atomic_swp8_5.S
[45/677] Generating outline_atomic_helpers.dir/outline_atomic_swp8_4.S
[46/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S
[47/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S
[48/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S
[49/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S
[50/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S
[51/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S
[52/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S
[53/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S
[54/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S
[55/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S
[56/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S
[57/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S
[58/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S
[59/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S
[60/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S
[61/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S
[62/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S
[63/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S
[64/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S
[65/677] Generating outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S
[66/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S
[67/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S
[68/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S
[69/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S
[70/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S
[71/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S
[72/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S
[73/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S
[74/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S
[75/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S
[76/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S
[77/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S
[78/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S
[79/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S
[80/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S
[81/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S
[82/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S
[83/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S
[84/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S
[85/677] Generating outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S
[86/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S
[87/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S
[88/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S
[89/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S
[90/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S
[91/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S
[92/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S
[93/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S
[94/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S
[95/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S
[96/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S
[97/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S
[98/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S
[99/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S
[100/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S
[101/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S
[102/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S
[103/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S
[104/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S
[105/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset1_1.S
[106/677] Generating outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S
[107/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset1_2.S
[108/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset1_3.S
[109/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset1_4.S
[110/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset2_3.S
[111/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset1_5.S
[112/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset2_1.S
[113/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset2_4.S
[114/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset2_2.S
[115/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset4_2.S
[116/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset4_1.S
[117/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset2_5.S
[118/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset4_3.S
[119/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset4_4.S
[120/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset4_5.S
[121/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset8_1.S
[122/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset8_3.S
[123/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset8_4.S
[124/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset8_5.S
[125/677] Generating outline_atomic_helpers.dir/outline_atomic_ldset8_2.S
[126/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfti.c.o
[127/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfdi.c.o
[128/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfsi.c.o
[129/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparetf2.c.o
[130/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divtc3.c.o
[131/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extenddftf2.c.o
[132/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendhftf2.c.o
[133/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendsftf2.c.o
[134/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfdi.c.o
[135/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfsi.c.o
[136/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfti.c.o
[137/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatditf.c.o
[138/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/multc3.c.o
[139/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntitf.c.o
[140/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsitf.c.o
[141/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunditf.c.o
[142/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfdf2.c.o
[143/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsitf.c.o
[144/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfhf2.c.o
[145/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattitf.c.o
[146/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfsf2.c.o
[147/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvdi2.c.o
[148/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvti2.c.o
[149/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvsi2.c.o
[150/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvdi3.c.o
[151/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvsi3.c.o
[152/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashrdi3.c.o
[153/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvti3.c.o
[154/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashlti3.c.o
[155/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addsf3.c.o
[156/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/adddf3.c.o
[157/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashldi3.c.o
[158/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashrti3.c.o
[159/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/bswapsi2.c.o
[160/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzdi2.c.o
[161/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/bswapdi2.c.o
[162/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cmpti2.c.o
[163/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzti2.c.o
[164/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzsi2.c.o
[165/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cmpdi2.c.o
[166/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzdi2.c.o
[167/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparedf2.c.o
[168/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparesf2.c.o
[169/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzsi2.c.o
[170/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzti2.c.o
[171/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmodsi4.c.o
[172/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmoddi4.c.o
[173/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdi3.c.o
[174/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmodti4.c.o
[175/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdc3.c.o
[176/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdf3.c.o
[177/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsi3.c.o
[178/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsc3.c.o
[179/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divti3.c.o
[180/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsf3.c.o
[181/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffsti2.c.o
[182/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendsfdf2.c.o
[183/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffsdi2.c.o
[184/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffssi2.c.o
[185/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendhfsf2.c.o
[186/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfdi.c.o
[187/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfsi.c.o
[188/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfti.c.o
[189/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfdi.c.o
[190/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfsi.c.o
[191/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfti.c.o
[192/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfsi.c.o
[193/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfdi.c.o
[194/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfti.c.o
[195/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfsi.c.o
[196/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatdidf.c.o
[197/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfdi.c.o
[198/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfti.c.o
[199/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatdisf.c.o
[200/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsidf.c.o
[201/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsisf.c.o
[202/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattidf.c.o
[203/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatundidf.c.o
[204/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattisf.c.o
[205/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsidf.c.o
[206/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsisf.c.o
[207/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatundisf.c.o
[208/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntidf.c.o
[209/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntisf.c.o
[210/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/int_util.c.o
[211/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/lshrdi3.c.o
[212/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/lshrti3.c.o
[213/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/moddi3.c.o
[214/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/modsi3.c.o
[215/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/modti3.c.o
[216/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldi3.c.o
[217/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldc3.c.o
[218/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulodi4.c.o
[219/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldf3.c.o
[220/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulosi4.c.o
[221/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muloti4.c.o
[222/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulsc3.c.o
[223/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/multi3.c.o
[224/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulsf3.c.o
[225/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvdi3.c.o
[226/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvsi3.c.o
[227/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negdf2.c.o
[228/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvti3.c.o
[229/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negdi2.c.o
[230/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negsf2.c.o
[231/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negti2.c.o
[232/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvdi2.c.o
[233/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/paritydi2.c.o
[234/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvti2.c.o
[235/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvsi2.c.o
[236/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/paritysi2.c.o
[237/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/parityti2.c.o
[238/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountdi2.c.o
[239/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountsi2.c.o
[240/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/powisf2.c.o
[241/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountti2.c.o
[242/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/os_version_check.c.o
[243/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/powidf2.c.o
[244/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subdf3.c.o
[245/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subsf3.c.o
[246/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvdi3.c.o
[247/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvti3.c.o
[248/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvsi3.c.o
[249/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncdfsf2.c.o
[250/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ucmpdi2.c.o
[251/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ucmpti2.c.o
[252/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncsfhf2.c.o
[253/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncdfhf2.c.o
[254/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivdi3.c.o
[255/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmodsi4.c.o
[256/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmoddi4.c.o
[257/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmodti4.c.o
[258/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivsi3.c.o
[259/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivti3.c.o
[260/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umoddi3.c.o
[261/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_clear_explicit.c.o
[262/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umodti3.c.o
[263/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umodsi3.c.o
[264/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_clear.c.o
[265/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_test_and_set.c.o
[266/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_signal_fence.c.o
[267/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_test_and_set_explicit.c.o
[268/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_thread_fence.c.o
[269/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clear_cache.c.o
[270/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cpu_model/aarch64.c.o
[271/677] Building C object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/aarch64/fp_mode.c.o
[272/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o
[273/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o
[274/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o
[275/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o
[276/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o
[277/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o
[278/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o
[279/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o
[280/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o
[281/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o
[282/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o
[283/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o
[284/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_4.S.o
[285/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o
[286/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_5.S.o
[287/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_1.S.o
[288/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_2.S.o
[289/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_3.S.o
[290/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_5.S.o
[291/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_4.S.o
[292/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_1.S.o
[293/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_2.S.o
[294/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_5.S.o
[295/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_4.S.o
[296/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_1.S.o
[297/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_3.S.o
[298/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o
[299/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_3.S.o
[300/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_1.S.o
[301/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_4.S.o
[302/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_5.S.o
[303/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_3.S.o
[304/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_2.S.o
[305/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_1.S.o
[306/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_4.S.o
[307/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_5.S.o
[308/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_2.S.o
[309/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_5.S.o
[310/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_3.S.o
[311/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_4.S.o
[312/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_2.S.o
[313/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_1.S.o
[314/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_3.S.o
[315/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_4.S.o
[316/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_5.S.o
[317/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S.o
[318/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S.o
[319/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S.o
[320/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S.o
[321/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S.o
[322/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S.o
[323/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S.o
[324/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S.o
[325/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S.o
[326/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S.o
[327/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S.o
[328/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S.o
[329/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S.o
[330/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S.o
[331/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S.o
[332/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S.o
[333/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S.o
[334/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S.o
[335/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S.o
[336/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S.o
[337/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S.o
[338/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S.o
[339/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S.o
[340/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S.o
[341/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S.o
[342/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o
[343/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S.o
[344/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S.o
[345/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S.o
[346/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S.o
[347/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S.o
[348/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S.o
[349/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S.o
[350/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S.o
[351/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S.o
[352/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S.o
[353/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S.o
[354/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S.o
[355/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S.o
[356/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S.o
[357/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S.o
[358/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S.o
[359/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S.o
[360/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S.o
[361/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S.o
[362/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S.o
[363/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S.o
[364/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S.o
[365/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S.o
[366/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S.o
[367/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S.o
[368/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S.o
[369/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S.o
[370/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S.o
[371/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S.o
[372/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o
[373/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S.o
[374/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S.o
[375/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S.o
[376/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S.o
[377/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_1.S.o
[378/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o
[379/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_3.S.o
[380/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o
[381/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o
[382/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o
[383/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o
[384/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o
[385/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o
[386/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o
[387/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o
[388/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o
[389/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o
[390/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o
[391/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o
[392/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o
[393/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparetf2.c.o
[394/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divtc3.c.o
[395/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extenddftf2.c.o
[396/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendhftf2.c.o
[397/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendsftf2.c.o
[398/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o
[399/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfdi.c.o
[400/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o
[401/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o
[402/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o
[403/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfsi.c.o
[404/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfti.c.o
[405/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfdi.c.o
[406/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfsi.c.o
[407/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfti.c.o
[408/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatditf.c.o
[409/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsitf.c.o
[410/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattitf.c.o
[411/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunditf.c.o
[412/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsitf.c.o
[413/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntitf.c.o
[414/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/multc3.c.o
[415/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfdf2.c.o
[416/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfhf2.c.o
[417/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfsf2.c.o
[418/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvdi2.c.o
[419/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvti2.c.o
[420/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvsi2.c.o
[421/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/adddf3.c.o
[422/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvsi3.c.o
[423/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvdi3.c.o
[424/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addsf3.c.o
[425/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvti3.c.o
[426/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashldi3.c.o
[427/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashrdi3.c.o
[428/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashlti3.c.o
[429/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashrti3.c.o
[430/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/bswapdi2.c.o
[431/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/bswapsi2.c.o
[432/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzdi2.c.o
[433/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzsi2.c.o
[434/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzti2.c.o
[435/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cmpdi2.c.o
[436/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cmpti2.c.o
[437/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzdi2.c.o
[438/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzti2.c.o
[439/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparesf2.c.o
[440/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparedf2.c.o
[441/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzsi2.c.o
[442/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdc3.c.o
[443/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdf3.c.o
[444/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdi3.c.o
[445/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmoddi4.c.o
[446/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmodti4.c.o
[447/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmodsi4.c.o
[448/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsi3.c.o
[449/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsc3.c.o
[450/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsf3.c.o
[451/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divti3.c.o
[452/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendsfdf2.c.o
[453/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffsdi2.c.o
[454/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendhfsf2.c.o
[455/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffsti2.c.o
[456/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffssi2.c.o
[457/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfsi.c.o
[458/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfdi.c.o
[459/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfti.c.o
[460/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfdi.c.o
[461/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfti.c.o
[462/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfsi.c.o
[463/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfdi.c.o
[464/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfti.c.o
[465/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfdi.c.o
[466/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfsi.c.o
[467/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfsi.c.o
[468/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfti.c.o
[469/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatdidf.c.o
[470/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsidf.c.o
[471/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsisf.c.o
[472/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatdisf.c.o
[473/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattidf.c.o
[474/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattisf.c.o
[475/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatundisf.c.o
[476/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsidf.c.o
[477/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsisf.c.o
[478/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatundidf.c.o
[479/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntidf.c.o
[480/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntisf.c.o
[481/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/int_util.c.o
[482/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/lshrdi3.c.o
[483/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/lshrti3.c.o
[484/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/modsi3.c.o
[485/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/moddi3.c.o
[486/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/modti3.c.o
[487/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldi3.c.o
[488/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldc3.c.o
[489/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulodi4.c.o
[490/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldf3.c.o
[491/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulosi4.c.o
[492/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muloti4.c.o
[493/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/multi3.c.o
[494/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulsc3.c.o
[495/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvdi3.c.o
[496/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvsi3.c.o
[497/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negdf2.c.o
[498/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvti3.c.o
[499/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulsf3.c.o
[500/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negdi2.c.o
[501/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negsf2.c.o
[502/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negti2.c.o
[503/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvdi2.c.o
[504/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvsi2.c.o
[505/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/paritydi2.c.o
[506/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvti2.c.o
[507/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/paritysi2.c.o
[508/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/parityti2.c.o
[509/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountdi2.c.o
[510/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountsi2.c.o
[511/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/powidf2.c.o
[512/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountti2.c.o
[513/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/os_version_check.c.o
[514/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subsf3.c.o
[515/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/powisf2.c.o
[516/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subdf3.c.o
[517/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvdi3.c.o
[518/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvsi3.c.o
[519/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvti3.c.o
[520/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncdfsf2.c.o
[521/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncsfhf2.c.o
[522/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncdfhf2.c.o
[523/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ucmpti2.c.o
[524/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ucmpdi2.c.o
[525/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmodsi4.c.o
[526/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivdi3.c.o
[527/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmoddi4.c.o
[528/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivsi3.c.o
[529/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmodti4.c.o
[530/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivti3.c.o
[531/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umodti3.c.o
[532/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umodsi3.c.o
[533/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umoddi3.c.o
[534/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_clear_explicit.c.o
[535/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_clear.c.o
[536/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_test_and_set.c.o
[537/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_test_and_set_explicit.c.o
[538/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_signal_fence.c.o
[539/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clear_cache.c.o
[540/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_thread_fence.c.o
[541/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/aarch64/fp_mode.c.o
[542/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cpu_model/aarch64.c.o
[543/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o
[544/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o
[545/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o
[546/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o
[547/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o
[548/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o
[549/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o
[550/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o
[551/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o
[552/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o
[553/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o
[554/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o
[555/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o
[556/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_4.S.o
[557/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_5.S.o
[558/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_1.S.o
[559/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_2.S.o
[560/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_5.S.o
[561/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_3.S.o
[562/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_4.S.o
[563/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_1.S.o
[564/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_2.S.o
[565/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_5.S.o
[566/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_3.S.o
[567/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_4.S.o
[568/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_1.S.o
[569/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o
[570/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_3.S.o
[571/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_1.S.o
[572/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_4.S.o
[573/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_5.S.o
[574/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_3.S.o
[575/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_2.S.o
[576/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_4.S.o
[577/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_1.S.o
[578/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_5.S.o
[579/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_3.S.o
[580/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_2.S.o
[581/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_1.S.o
[582/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_2.S.o
[583/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_4.S.o
[584/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_5.S.o
[585/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_3.S.o
[586/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_4.S.o
[587/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_5.S.o
[588/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S.o
[589/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S.o
[590/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S.o
[591/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S.o
[592/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S.o
[593/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S.o
[594/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S.o
[595/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S.o
[596/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S.o
[597/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S.o
[598/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S.o
[599/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S.o
[600/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S.o
[601/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S.o
[602/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S.o
[603/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S.o
[604/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S.o
[605/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S.o
[606/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S.o
[607/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S.o
[608/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S.o
[609/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S.o
[610/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S.o
[611/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S.o
[612/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S.o
[613/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o
[614/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S.o
[615/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S.o
[616/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S.o
[617/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S.o
[618/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S.o
[619/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S.o
[620/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S.o
[621/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S.o
[622/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S.o
[623/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S.o
[624/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S.o
[625/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S.o
[626/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S.o
[627/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S.o
[628/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S.o
[629/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S.o
[630/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S.o
[631/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S.o
[632/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S.o
[633/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S.o
[634/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S.o
[635/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S.o
[636/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S.o
[637/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S.o
[638/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S.o
[639/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S.o
[640/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S.o
[641/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S.o
[642/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o
[643/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S.o
[644/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S.o
[645/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_1.S.o
[646/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S.o
[647/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S.o
[648/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S.o
[649/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o
[650/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_3.S.o
[651/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o
[652/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o
[653/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o
[654/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o
[655/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o
[656/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o
[657/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o
[658/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o
[659/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o
[660/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o
[661/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o
[662/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o
[663/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o
[664/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o
[665/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o
[666/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfiling.c.o
[667/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingPlatformDarwin.c.o
[668/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o
[669/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingInternal.c.o
[670/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingBuffer.c.o
[671/677] Building ASM object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o
[672/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingVersionVar.c.o
[673/677] Building C object lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingWriter.c.o
[674/677] Linking C static library lib/builtins/libclang_rt.cc_kext_arm64_osx.a
FAILED: [code=137] lib/builtins/libclang_rt.cc_kext_arm64_osx.a 
: && /nix/store/nvmq3263w3d4h4bnxnajmqmd5qazxasl-cmake-minimal-3.31.7/bin/cmake -E rm -f lib/builtins/libclang_rt.cc_kext_arm64_osx.a && /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar qc lib/builtins/libclang_rt.cc_kext_arm64_osx.a  lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparetf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divtc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extenddftf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendhftf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendsftf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatditf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunditf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/multc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfdf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfhf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/adddf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashldi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashlti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashrdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashrti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/bswapdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/bswapsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cmpti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparedf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparesf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmodti4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendsfdf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendhfsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffsdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffssi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffsti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatdidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatdisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatundidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatundisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/int_util.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/lshrdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/lshrti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/moddi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/modsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/modti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulodi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulosi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muloti4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulsc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/multi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negdf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/os_version_check.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/paritydi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/paritysi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/parityti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/powidf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/powisf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subdf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncdfhf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncdfsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncsfhf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ucmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ucmpti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmodti4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umoddi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umodsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umodti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_clear.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_clear_explicit.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_test_and_set.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_test_and_set_explicit.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_signal_fence.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_thread_fence.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clear_cache.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cpu_model/aarch64.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/aarch64/fp_mode.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfiling.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingBuffer.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingPlatformDarwin.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingWriter.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingInternal.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingVersionVar.c.o && /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ranlib lib/builtins/libclang_rt.cc_kext_arm64_osx.a && /nix/store/nvmq3263w3d4h4bnxnajmqmd5qazxasl-cmake-minimal-3.31.7/bin/cmake -E touch lib/builtins/libclang_rt.cc_kext_arm64_osx.a && :
/bin/sh: line 1: 60824 Killed: 9               /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar qc lib/builtins/libclang_rt.cc_kext_arm64_osx.a lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparetf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divtc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extenddftf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendhftf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendsftf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixtfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunstfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatditf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunditf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntitf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/multc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfdf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfhf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/trunctfsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/absvti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/adddf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/addvti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashldi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashlti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashrdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ashrti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/bswapdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/bswapsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clzti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cmpti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparedf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/comparesf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ctzti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divmodti4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/divti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendsfdf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/extendhfsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffsdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffssi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ffsti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixdfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixsfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunsdfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfdi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfsi.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/fixunssfti.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatdidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatdisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatsisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floattisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatundidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatundisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatunsisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntidf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/floatuntisf.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/int_util.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/lshrdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/lshrti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/moddi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/modsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/modti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muldi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulodi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulosi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/muloti4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulsc3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/multi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/mulvti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negdf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/negvti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/os_version_check.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/paritydi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/paritysi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/parityti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountsi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/popcountti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/powidf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/powisf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subdf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subsf3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/subvti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncdfhf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncdfsf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/truncsfhf2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ucmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/ucmpti2.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivdi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivmodti4.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/udivti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umoddi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umodsi3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/umodti3.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_clear.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_clear_explicit.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_test_and_set.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_flag_test_and_set_explicit.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_signal_fence.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/atomic_thread_fence.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/clear_cache.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/cpu_model/aarch64.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/aarch64/fp_mode.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfiling.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingBuffer.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingPlatformDarwin.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingWriter.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingInternal.c.o lib/builtins/CMakeFiles/clang_rt.cc_kext_arm64_osx.dir/__/profile/InstrProfilingVersionVar.c.o
[675/677] Linking C static library lib/builtins/libclang_rt.builtins_arm64_osx.a
FAILED: [code=137] lib/builtins/libclang_rt.builtins_arm64_osx.a 
: && /nix/store/nvmq3263w3d4h4bnxnajmqmd5qazxasl-cmake-minimal-3.31.7/bin/cmake -E rm -f lib/builtins/libclang_rt.builtins_arm64_osx.a && /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar qc lib/builtins/libclang_rt.builtins_arm64_osx.a  lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparetf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divtc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extenddftf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendhftf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendsftf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatditf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunditf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/multc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfdf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfhf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/adddf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashldi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashlti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashrdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashrti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/bswapdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/bswapsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cmpti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparedf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparesf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmodti4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendsfdf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendhfsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffsdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffssi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffsti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatdidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatdisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatundidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatundisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/int_util.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/lshrdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/lshrti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/moddi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/modsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/modti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulodi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulosi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muloti4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulsc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/multi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negdf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/os_version_check.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/paritydi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/paritysi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/parityti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/powidf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/powisf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subdf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncdfhf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncdfsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncsfhf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ucmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ucmpti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmodti4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umoddi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umodsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umodti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_clear.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_clear_explicit.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_test_and_set.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_test_and_set_explicit.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_signal_fence.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_thread_fence.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clear_cache.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cpu_model/aarch64.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/aarch64/fp_mode.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o && /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ranlib lib/builtins/libclang_rt.builtins_arm64_osx.a && /nix/store/nvmq3263w3d4h4bnxnajmqmd5qazxasl-cmake-minimal-3.31.7/bin/cmake -E touch lib/builtins/libclang_rt.builtins_arm64_osx.a && :
/bin/sh: line 1: 60808 Killed: 9               /nix/store/01i4ndgqvks9q4qnrmiaq1jjqxbmsxb8-clang-wrapper-19.1.7/bin/ar qc lib/builtins/libclang_rt.builtins_arm64_osx.a lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparetf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divtc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extenddftf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendhftf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendsftf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixtfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunstfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatditf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunditf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntitf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/multc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfdf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfhf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/trunctfsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/absvti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/adddf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/addvti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashldi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashlti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashrdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ashrti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/bswapdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/bswapsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clzti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cmpti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparedf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/comparesf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ctzti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divmodti4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/divti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendsfdf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/extendhfsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffsdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffssi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ffsti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixdfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixsfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunsdfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfdi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfsi.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/fixunssfti.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatdidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatdisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatsisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floattisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatundidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatundisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatunsisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntidf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/floatuntisf.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/int_util.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/lshrdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/lshrti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/moddi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/modsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/modti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muldi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulodi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulosi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/muloti4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulsc3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/multi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/mulvti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negdf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/negvti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/os_version_check.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/paritydi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/paritysi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/parityti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountsi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/popcountti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/powidf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/powisf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subdf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subsf3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/subvti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncdfhf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncdfsf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/truncsfhf2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ucmpdi2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/ucmpti2.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivdi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmoddi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmodsi4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivmodti4.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/udivti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umoddi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umodsi3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/umodti3.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_clear.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_clear_explicit.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_test_and_set.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_flag_test_and_set_explicit.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_signal_fence.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/atomic_thread_fence.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/clear_cache.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/cpu_model/aarch64.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/aarch64/fp_mode.c.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_cas16_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_swp8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldadd8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldclr8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldeor8_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset1_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset2_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset4_5.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_1.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_2.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_3.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_4.S.o lib/builtins/CMakeFiles/clang_rt.builtins_arm64_osx.dir/outline_atomic_helpers.dir/outline_atomic_ldset8_5.S.o
ninja: build stopped: subcommand failed.
```
