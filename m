From: "samuelmarquis" <samuelmarquis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ocamlPackages.llvm
Date: Fri, 16 Jan 2026 18:38:22 +0000
Message-ID: <480780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480780
X-GitHub-Login: samuelmarquis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -p ocamlPackages.llvm`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318847551

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1d5kb4i5wr1w0jknmx95hly4fvkrh3gz-llvm-src-21.1.7
source root is llvm-src-21.1.7
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./llvm/cmake/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/share/doc/LLVM -DCMAKE_INSTALL_INFODIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/include -DCMAKE_INSTALL_SBINDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/lib -DCMAKE_STRIP=/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/strip -DCMAKE_RANLIB=/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/ranlib -DCMAKE_AR=/nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7 -DBUILD_SHARED_LIBS=YES -DLLVM_OCAML_OUT_OF_TREE=TRUE -DLLVM_OCAML_INSTALL_PATH=/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/ocaml -DLLVM_OCAML_EXTERNAL_LLVM_LIBDIR=/nix/store/wpidnlc13l6j0cfpdbwzmg77w4w5g374-llvm-21.1.7-lib/lib
-- The C compiler identification is Clang 21.1.7
-- The CXX compiler identification is Clang 21.1.7
-- The ASM compiler identification is Clang with GNU-like command-line
-- Found assembler: /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
warning: unhandled Platform key FamilyDisplayName
-- Found libtool - /nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Toolchains/XcodeDefault.xctoolchain/usr/bin/libtool
-- Found Python3: /nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/bin/python3.13 (found suitable version "3.13.11", minimum required is "3.8") found components: Interpreter
-- Performing Test LLVM_LIBSTDCXX_MIN
-- Performing Test LLVM_LIBSTDCXX_MIN - Success
-- Performing Test LLVM_LIBSTDCXX_SOFT_ERROR
-- Performing Test LLVM_LIBSTDCXX_SOFT_ERROR - Success
-- Looking for __GLIBC__
-- Looking for __GLIBC__ - not found
-- Looking for valgrind/valgrind.h
-- Looking for valgrind/valgrind.h - not found
-- Looking for FE_ALL_EXCEPT
-- Looking for FE_ALL_EXCEPT - found
-- Looking for FE_INEXACT
-- Looking for FE_INEXACT - found
-- Performing Test HAVE_BUILTIN_THREAD_POINTER
-- Performing Test HAVE_BUILTIN_THREAD_POINTER - Success
-- Looking for CrashReporterClient.h
-- Looking for CrashReporterClient.h - not found
-- Performing Test HAVE_CRASHREPORTER_INFO
-- Performing Test HAVE_CRASHREPORTER_INFO - Success
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Looking for pthread_rwlock_init in pthread
-- Looking for pthread_rwlock_init in pthread - found
-- Looking for pthread_mutex_lock in pthread
-- Looking for pthread_mutex_lock in pthread - found
-- Looking for dlopen in dl
-- Looking for dlopen in dl - found
-- Looking for shm_open in rt
-- Looking for shm_open in rt - not found
-- Looking for pfm_initialize in pfm
-- Looking for pfm_initialize in pfm - not found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found ZLIB: /nix/store/2m8z1qbn9ixxr1cmw9k9bzbcry5y2rwm-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Looking for compress2
-- Looking for compress2 - found
-- Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR) 
-- Looking for histedit.h
-- Looking for histedit.h - found
-- Could NOT find LibEdit (missing: LibEdit_LIBRARIES) (found version "2.11")
-- Looking for arc4random
-- Looking for arc4random - found
-- Looking for backtrace
-- Looking for backtrace - found
-- backtrace facility detected in default set of libraries
-- Found Backtrace: /nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW
-- Performing Test C_SUPPORTS_WERROR_UNGUARDED_AVAILABILITY_NEW - Success
-- Looking for __register_frame
-- Looking for __register_frame - found
-- Looking for __deregister_frame
-- Looking for __deregister_frame - found
-- Looking for __unw_add_dynamic_fde
-- Looking for __unw_add_dynamic_fde - found
-- Looking for _Unwind_Backtrace
-- Looking for _Unwind_Backtrace - found
-- Looking for getpagesize
-- Looking for getpagesize - found
-- Looking for sysconf
-- Looking for sysconf - found
-- Looking for getrusage
-- Looking for getrusage - found
-- Looking for isatty
-- Looking for isatty - found
-- Looking for futimens
-- Looking for futimens - found
-- Looking for futimes
-- Looking for futimes - found
-- Looking for getauxval
-- Looking for getauxval - not found
-- Looking for mallctl
-- Looking for mallctl - not found
-- Looking for mallinfo
-- Looking for mallinfo - not found
-- Looking for mallinfo2
-- Looking for mallinfo2 - not found
-- Looking for malloc_zone_statistics
-- Looking for malloc_zone_statistics - found
-- Looking for posix_spawn
-- Looking for posix_spawn - found
-- Looking for pread
-- Looking for pread - found
-- Looking for sbrk
-- Looking for sbrk - found
-- Looking for strerror_r
-- Looking for strerror_r - found
-- Looking for strerror_s
-- Looking for strerror_s - not found
-- Looking for setenv
-- Looking for setenv - found
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIMESPEC_TV_NSEC - Success
-- Performing Test HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC
-- Performing Test HAVE_STRUCT_STAT_ST_MTIM_TV_NSEC - Failed
-- Looking for pthread_getname_np
-- Looking for pthread_getname_np - found
-- Looking for pthread_setname_np
-- Looking for pthread_setname_np - found
-- Looking for pthread_get_name_np
-- Looking for pthread_get_name_np - not found
-- Looking for pthread_set_name_np
-- Looking for pthread_set_name_np - not found
-- Looking for dlopen
-- Looking for dlopen - found
-- Looking for proc_pid_rusage
-- Looking for proc_pid_rusage - found
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_WITHOUT_LIB - Success
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS64_WITHOUT_LIB - Success
-- Performing Test LLVM_HAS_ATOMICS
-- Performing Test LLVM_HAS_ATOMICS - Success
-- LLVM host triple: aarch64-apple-darwin25.2.0
-- Native target architecture is AArch64
-- Threads enabled.
-- Doxygen disabled.
warning: unhandled Platform key FamilyDisplayName
error: tool 'ld-classic' not found
warning: unhandled Platform key FamilyDisplayName
-- Found ld64 - /nix/store/8yy15sk3826gb00zp44xxrm8by9i3ia0-clang-wrapper-21.1.7/bin/ld
-- Found OCaml: /nix/store/4nvasvi0w6fagkyv13nriyqkrla83rg7-ocaml5.3.0-findlib-1.9.8/bin/ocamlfind
-- OCaml bindings enabled.
-- Could NOT find Python module pygments
-- Could NOT find Python module pygments.lexers.c_cpp
-- Could NOT find Python module yaml
-- LLVM default target triple: aarch64-apple-darwin25.2.0
-- Performing Test C_SUPPORTS_FPIC
-- Performing Test C_SUPPORTS_FPIC - Success
-- Performing Test CXX_SUPPORTS_FPIC
-- Performing Test CXX_SUPPORTS_FPIC - Success
-- Building with -fPIC
-- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
-- Performing Test C_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Failed
-- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION
-- Performing Test CXX_SUPPORTS_FNO_SEMANTIC_INTERPOSITION - Failed
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG
-- Performing Test SUPPORTS_FVISIBILITY_INLINES_HIDDEN_FLAG - Success
-- Performing Test C_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG
-- Performing Test C_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG - Success
-- Performing Test CXX_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG
-- Performing Test CXX_SUPPORTS_CXX98_COMPAT_EXTRA_SEMI_FLAG - Success
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG
-- Performing Test CXX_SUPPORTS_SUGGEST_OVERRIDE_FLAG - Success
-- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL
-- Performing Test CXX_WSUGGEST_OVERRIDE_ALLOWS_ONLY_FINAL - Success
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP
-- Performing Test C_WCOMMENT_ALLOWS_LINE_WRAP - Success
-- Performing Test C_SUPPORTS_MISLEADING_INDENTATION_FLAG
-- Performing Test C_SUPPORTS_MISLEADING_INDENTATION_FLAG - Success
-- Performing Test CXX_SUPPORTS_MISLEADING_INDENTATION_FLAG
-- Performing Test CXX_SUPPORTS_MISLEADING_INDENTATION_FLAG - Success
-- Performing Test C_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG
-- Performing Test C_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG - Success
-- Performing Test CXX_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG
-- Performing Test CXX_SUPPORTS_CTAD_MAYBE_UNSPPORTED_FLAG - Success
-- Looking for os_signpost_interval_begin
-- Looking for os_signpost_interval_begin - found
-- Performing Test macos_signposts_usable
-- Performing Test macos_signposts_usable - Success
-- Linker detection: Apple
-- Performing Test LLVM_LINKER_SUPPORTS_NO_EXPORTED_SYMBOLS
-- Performing Test LLVM_LINKER_SUPPORTS_NO_EXPORTED_SYMBOLS - Success
-- Performing Test LLVM_LINKER_SUPPORTS_NO_WARN_DUPLICATE_LIBRARIES
-- Performing Test LLVM_LINKER_SUPPORTS_NO_WARN_DUPLICATE_LIBRARIES - Success
-- Performing Test LLVM_LINKER_SUPPORTS_B_SYMBOLIC_FUNCTIONS
-- Performing Test LLVM_LINKER_SUPPORTS_B_SYMBOLIC_FUNCTIONS - Failed
-- Performing Test HAS_WERROR_GLOBAL_CTORS
-- Performing Test HAS_WERROR_GLOBAL_CTORS - Success
-- Performing Test LLVM_HAS_NOGLOBAL_CTOR_MUTEX
-- Performing Test LLVM_HAS_NOGLOBAL_CTOR_MUTEX - Failed
-- Looking for __x86_64__
-- Looking for __x86_64__ - not found
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Looking for logf128
-- Looking for logf128 - not found
-- Targeting AArch64
-- Targeting AMDGPU
-- Targeting ARM
-- Targeting AVR
-- Targeting BPF
-- Targeting Hexagon
-- Targeting Lanai
-- Targeting LoongArch
-- Targeting Mips
-- Targeting MSP430
-- Targeting NVPTX
-- Targeting PowerPC
-- Targeting RISCV
-- Targeting Sparc
-- Targeting SPIRV
-- Targeting SystemZ
-- Targeting VE
-- Targeting WebAssembly
-- Targeting X86
-- Targeting XCore
-- Not building llvm-mt because libxml2 is not available
[33mCMake Warning (dev) at tools/polly/lib/External/CMakeLists.txt:30 (elseif):
  ELSEIF called with no arguments, it will be skipped.
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- ISL version: isl-0.25-193-g8621c60c
-- Performing Test HAS_ATTRIBUTE_WARN_UNUSED_RESULT
-- Performing Test HAS_ATTRIBUTE_WARN_UNUSED_RESULT - Success
-- Performing Test HAVE___ATTRIBUTE__
-- Performing Test HAVE___ATTRIBUTE__ - Success
-- Performing Test HAVE_DECL_FFS
-- Performing Test HAVE_DECL_FFS - Success
-- Performing Test HAVE_DECL___BUILTIN_FFS
-- Performing Test HAVE_DECL___BUILTIN_FFS - Success
-- Performing Test HAVE_DECL__BITSCANFORWARD
-- Performing Test HAVE_DECL__BITSCANFORWARD - Failed
-- Performing Test HAVE_DECL_STRCASECMP
-- Performing Test HAVE_DECL_STRCASECMP - Success
-- Performing Test HAVE_DECL__STRICMP
-- Performing Test HAVE_DECL__STRICMP - Failed
-- Performing Test HAVE_DECL_STRNCASECMP
-- Performing Test HAVE_DECL_STRNCASECMP - Success
-- Performing Test HAVE_DECL__STRNICMP
-- Performing Test HAVE_DECL__STRNICMP - Failed
-- Performing Test HAVE_DECL_SNPRINTF
-- Performing Test HAVE_DECL_SNPRINTF - Success
-- Performing Test HAVE_DECL__SNPRINTF
-- Performing Test HAVE_DECL__SNPRINTF - Failed
-- Performing Test HAVE_UINT8T
-- Performing Test HAVE_UINT8T - Failed
-- Performing Test HAVE_STDINT_H
-- Performing Test HAVE_STDINT_H - Success
-- Performing Test HAVE_INTTYPES_H
-- Performing Test HAVE_INTTYPES_H - Success
-- Performing Test HAVE_SYS_INTTYPES_H
-- Performing Test HAVE_SYS_INTTYPES_H - Success
-- Registering Polly as a pass plugin (static build: ON)
[33mCMake Warning at /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/include" is
  absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:99 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/lib/$<TARGET_FILE_NAME:Polly>"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:129 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/lib/$<TARGET_FILE_NAME:PollyISL>"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:129 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/lib/$<TARGET_FILE_NAME:LLVMPolly>"
  is absolute, it overrides base path: "${POLLY_INSTALL_PREFIX}".
Call Stack (most recent call first):
  tools/polly/cmake/CMakeLists.txt:129 (extend_path)

[0m
-- Registering ExampleIRTransforms as a pass plugin (static build: OFF)
-- Registering Bye as a pass plugin (static build: OFF)
[33mCMake Warning at /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/cmake/Modules/ExtendPath.cmake:13 (message):
  Since
  "/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/include" is
  absolute, it overrides base path: "${LLVM_INSTALL_PREFIX}".
Call Stack (most recent call first):
  cmake/modules/CMakeLists.txt:123 (extend_path)

[0m
[33mCMake Warning at /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/cmake/Modules/ExtendPath.cmake:13 (message):
  Since "/nix/store/kz3mk9as615w0nl8kv17kvhlnmxbh73z-ocaml-llvm-21.1.7/bin"
  is absolute, it overrides base path: "${LLVM_INSTALL_PREFIX}".
Call Stack (most recent call first):
  cmake/modules/CMakeLists.txt:142 (extend_path)

[0m
-- Could NOT find Git (missing: GIT_EXECUTABLE) 
-- Google Benchmark version: v0.0.0, normalized to 0.0.0
-- Looking for shm_open in rt
-- Looking for shm_open in rt - not found
-- Performing Test HAVE_CXX_FLAG_WALL
-- Performing Test HAVE_CXX_FLAG_WALL - Success
-- Performing Test HAVE_CXX_FLAG_WEXTRA
-- Performing Test HAVE_CXX_FLAG_WEXTRA - Success
-- Performing Test HAVE_CXX_FLAG_WSHADOW
-- Performing Test HAVE_CXX_FLAG_WSHADOW - Success
-- Performing Test HAVE_CXX_FLAG_WFLOAT_EQUAL
-- Performing Test HAVE_CXX_FLAG_WFLOAT_EQUAL - Success
-- Performing Test HAVE_CXX_FLAG_WOLD_STYLE_CAST
-- Performing Test HAVE_CXX_FLAG_WOLD_STYLE_CAST - Success
-- Performing Test HAVE_CXX_FLAG_WSUGGEST_OVERRIDE
-- Performing Test HAVE_CXX_FLAG_WSUGGEST_OVERRIDE - Success
-- Performing Test HAVE_CXX_FLAG_PEDANTIC
-- Performing Test HAVE_CXX_FLAG_PEDANTIC - Success
-- Performing Test HAVE_CXX_FLAG_PEDANTIC_ERRORS
-- Performing Test HAVE_CXX_FLAG_PEDANTIC_ERRORS - Success
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32
-- Performing Test HAVE_CXX_FLAG_WSHORTEN_64_TO_32 - Success
-- Performing Test HAVE_CXX_FLAG_FSTRICT_ALIASING
-- Performing Test HAVE_CXX_FLAG_FSTRICT_ALIASING - Success
-- Performing Test HAVE_CXX_FLAG_WNO_DEPRECATED_DECLARATIONS
-- Performing Test HAVE_CXX_FLAG_WNO_DEPRECATED_DECLARATIONS - Success
-- Performing Test HAVE_CXX_FLAG_FNO_EXCEPTIONS
-- Performing Test HAVE_CXX_FLAG_FNO_EXCEPTIONS - Success
-- Performing Test HAVE_CXX_FLAG_WSTRICT_ALIASING
-- Performing Test HAVE_CXX_FLAG_WSTRICT_ALIASING - Success
-- Performing Test HAVE_CXX_FLAG_WD654
-- Performing Test HAVE_CXX_FLAG_WD654 - Failed
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY
-- Performing Test HAVE_CXX_FLAG_WTHREAD_SAFETY - Success
-- Enabling additional flags: -DINCLUDE_DIRECTORIES=/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/third-party/benchmark/include
-- Compiling and running to test HAVE_THREAD_SAFETY_ATTRIBUTES
-- Performing Test HAVE_THREAD_SAFETY_ATTRIBUTES -- success
-- Performing Test HAVE_CXX_FLAG_COVERAGE
-- Performing Test HAVE_CXX_FLAG_COVERAGE - Success
-- Compiling and running to test HAVE_GNU_POSIX_REGEX
-- Performing Test HAVE_GNU_POSIX_REGEX -- failed to compile
-- Compiling and running to test HAVE_POSIX_REGEX
-- Performing Test HAVE_POSIX_REGEX -- success
-- Compiling and running to test HAVE_STEADY_CLOCK
-- Performing Test HAVE_STEADY_CLOCK -- success
-- Compiling and running to test HAVE_PTHREAD_AFFINITY
-- Performing Test HAVE_PTHREAD_AFFINITY -- failed to compile
-- Configuring done (21.6s)
-- Generating done (3.3s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    LLVM_OCAML_EXTERNAL_LLVM_LIBDIR

[0m
-- Build files have been written to: /private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j14 SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash ocaml_all
[  0%] Built target ocaml_make_directory
[  0%] [1m[34mBuilding OCaml stub object file PowerPC_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file LoongArch_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file Hexagon_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file Lanai_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file Mips_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file AArch64_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file AVR_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file RISCV_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file ARM_ocaml.o[0m
[  0%] [1m[34mCopying llvm_ocaml.c to build area[0m
[  0%] [1m[34mBuilding OCaml stub object file NVPTX_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file BPF_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file MSP430_ocaml.o[0m
[  0%] [1m[34mBuilding OCaml stub object file AMDGPU_ocaml.o[0m
[  0%] [1m[34mCopying llvm.mli to build area[0m
[  0%] [1m[34mCopying llvm.ml to build area[0m
[  0%] [1m[34mBuilding OCaml library llvm_BPF[0m
[  0%] [1m[34mBuilding OCaml library llvm_LoongArch[0m
[  0%] [1m[34mBuilding OCaml library llvm_NVPTX[0m
[  0%] [1m[34mBuilding OCaml library llvm_AVR[0m
[  0%] [1m[34mBuilding OCaml library llvm_RISCV[0m
[  0%] [1m[34mBuilding OCaml library llvm_Lanai[0m
[  0%] [1m[34mBuilding OCaml library llvm_ARM[0m
[  0%] [1m[34mBuilding OCaml library llvm_PowerPC[0m
[  0%] [1m[34mBuilding OCaml library llvm_Hexagon[0m
[  0%] [1m[34mBuilding OCaml library llvm_MSP430[0m
[  0%] [1m[34mBuilding OCaml library llvm_AMDGPU[0m
[  0%] [1m[34mBuilding OCaml library llvm_AArch64[0m
[  0%] [1m[34mBuilding OCaml library llvm_Mips[0m
[  0%] [1m[34mBuilding OCaml stub object file llvm_ocaml.o[0m
[1m/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/llvm/llvm_ocaml.c:1167:27: [0m[0;1;35mwarning: [0m[1m'LLVMConstNUWNeg' is deprecated: Use LLVMConstNull instead. [-Wdeprecated-declarations][0m
 1167 |   LLVMValueRef NegValue = LLVMConstNUWNeg(Value_val(Value));[0m
      | [0;1;32m                          ^
[0m[1m/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/include/llvm-c/Core.h:2537:12: [0m[0;1;36mnote: [0m'LLVMConstNUWNeg' has been explicitly marked deprecated here[0m
 2537 | LLVM_C_ABI LLVM_ATTRIBUTE_C_DEPRECATED([0m
      | [0;1;32m           ^
[0m[1m/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/include/llvm-c/Deprecated.h:26:23: [0m[0;1;36mnote: [0mexpanded from macro 'LLVM_ATTRIBUTE_C_DEPRECATED'[0m
   26 |   decl [0;34m__attribute__[0m((deprecated(message)))[0m
      | [0;1;32m                      ^
[0m[1m/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/llvm/llvm_ocaml.c:2364:7: [0m[0;1;35mwarning: [0m[1m'LLVMBuildNUWNeg' is deprecated: Use LLVMBuildNeg + LLVMSetNUW instead. [-Wdeprecated-declarations][0m
 2364 |       LLVMBuildNUWNeg(Builder_val(B), Value_val(X), String_val(Name)));[0m
      | [0;1;32m      ^
[0m[1m/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/include/llvm-c/Core.h:4587:12: [0m[0;1;36mnote: [0m'LLVMBuildNUWNeg' has been explicitly marked deprecated here[0m
 4587 | LLVM_C_ABI LLVM_ATTRIBUTE_C_DEPRECATED([0m
      | [0;1;32m           ^
[0m[1m/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/include/llvm-c/Deprecated.h:26:23: [0m[0;1;36mnote: [0mexpanded from macro 'LLVM_ATTRIBUTE_C_DEPRECATED'[0m
   26 |   decl [0;34m__attribute__[0m((deprecated(message)))[0m
      | [0;1;32m                      ^
[0m2 warnings generated.
[  0%] [1m[34mBuilding OCaml library llvm[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_AArch64[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_LoongArch[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_NVPTX[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_Mips[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_Hexagon[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_RISCV[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_MSP430[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_ARM[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_PowerPC[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_BPF[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_AVR[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_Lanai[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm_AMDGPU[0m
[  0%] [1m[34mBuilding OCaml documentation for llvm[0m
[1m[34mCopying OCaml library component llvm_Hexagon.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.cma to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_ARM.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_Hexagon.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_AArch64.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_AVR.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_AMDGPU.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_BPF.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_NVPTX.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_Mips.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_Lanai.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_RISCV.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_LoongArch.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_PowerPC.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm_MSP430.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm.mli to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm.cma to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.a to intermediate area[0m
[1m[34mCopying OCaml library component libllvm.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm.cmxa to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.cmti to intermediate area[0m
[1m[34mCopying OCaml library component llvm.a to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.cmt to intermediate area[0m
[1m[34mCopying OCaml library component llvm.cmi to intermediate area[0m
[1m[34mCopying OCaml library component llvm_ARM.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Hexagon.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AArch64.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AMDGPU.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_BPF.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_AVR.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_PowerPC.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_NVPTX.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_LoongArch.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Mips.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_RISCV.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_Lanai.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm_MSP430.cmx to intermediate area[0m
[1m[34mCopying OCaml library component llvm.cmti to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_AArch64.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_AMDGPU.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_Hexagon.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_ARM.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_BPF.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_LoongArch.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_AVR.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_PowerPC.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_Mips.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_NVPTX.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_Lanai.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_RISCV.dylib to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm_MSP430.dylib to intermediate area[0m
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_AArch64.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_AMDGPU.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_AArch64.dir/build.make:175: ocaml_llvm_AArch64] Error 1
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_AMDGPU.dir/build.make:175: ocaml_llvm_AMDGPU] Error 1
make[2]: *** [CMakeFiles/Makefile2:38449: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_AMDGPU.dir/all] Error 2
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/Makefile2:38417: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_AArch64.dir/all] Error 2
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_Hexagon.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_Hexagon.dir/build.make:175: ocaml_llvm_Hexagon] Error 1
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_ARM.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[2]: *** [CMakeFiles/Makefile2:38577: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_Hexagon.dir/all] Error 2
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_ARM.dir/build.make:175: ocaml_llvm_ARM] Error 1
Error copying file "make[2]: *** [CMakeFiles/Makefile2:38481: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_ARM.dir/all] Error 2
/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_BPF.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_LoongArch.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_BPF.dir/build.make:175: ocaml_llvm_BPF] Error 1
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_LoongArch.dir/build.make:175: ocaml_llvm_LoongArch] Error 1
make[2]: *** [CMakeFiles/Makefile2:38545: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_BPF.dir/all] Error 2
make[2]: *** [CMakeFiles/Makefile2:38641: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_LoongArch.dir/all] Error 2
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_AVR.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_AVR.dir/build.make:175: ocaml_llvm_AVR] Error 1
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_PowerPC.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[2]: *** [CMakeFiles/Makefile2:38513: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_AVR.dir/all] Error 2
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_PowerPC.dir/build.make:175: ocaml_llvm_PowerPC] Error 1
make[2]: *** [CMakeFiles/Makefile2:38769: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_PowerPC.dir/all] Error 2
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_Mips.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_Mips.dir/build.make:175: ocaml_llvm_Mips] Error 1
make[2]: *** [CMakeFiles/Makefile2:38673: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_Mips.dir/all] Error 2
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_NVPTX.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_NVPTX.dir/build.make:175: ocaml_llvm_NVPTX] Error 1
make[2]: *** [CMakeFiles/Makefile2:38737: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_NVPTX.dir/all] Error 2
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_Lanai.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_RISCV.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_Lanai.dir/build.make:175: ocaml_llvm_Lanai] Error 1
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_RISCV.dir/build.make:175: ocaml_llvm_RISCV] Error 1
make[2]: *** [CMakeFiles/Makefile2:38609: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_Lanai.dir/all] Error 2
make[2]: *** [CMakeFiles/Makefile2:38801: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_RISCV.dir/all] Error 2
[1m[34mCopying OCaml library component llvm.cmt to intermediate area[0m
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/backends/dllllvm_MSP430.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/backends/CMakeFiles/ocaml_llvm_MSP430.dir/build.make:175: ocaml_llvm_MSP430] Error 1
make[2]: *** [CMakeFiles/Makefile2:38705: bindings/ocaml/backends/CMakeFiles/ocaml_llvm_MSP430.dir/all] Error 2
[1m[34mCopying OCaml library component llvm.cmx to intermediate area[0m
[1m[34mCopying OCaml library component dllllvm.dylib to intermediate area[0m
Error copying file "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/bindings/ocaml/llvm/dllllvm.dylib" to "/private/tmp/nix-build-ocaml-llvm-21.1.7.drv-0/llvm-src-21.1.7/llvm/build/./lib/ocaml/llvm/".
make[3]: *** [bindings/ocaml/llvm/CMakeFiles/ocaml_llvm.dir/build.make:190: ocaml_llvm] Error 1
make[2]: *** [CMakeFiles/Makefile2:38317: bindings/ocaml/llvm/CMakeFiles/ocaml_llvm.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:13789: CMakeFiles/ocaml_all.dir/rule] Error 2
make: *** [Makefile:202: ocaml_all] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/sam/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/0vn9444lszwlxrg98krrpyfdl4hgdzy6-lix-2.93.0/share`
 - nixpkgs: `/nix/store/kybn3gi1myqgsndhd8mzq6sfq1c9aw8k-source`

### Notify maintainers

@vbgl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480780
