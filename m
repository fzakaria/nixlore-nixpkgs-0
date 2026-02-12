From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.rapidfuzz
Date: Thu, 12 Feb 2026 14:04:34 +0000
Message-ID: <489271.c3891150385@nixpkgs.nixlore.dev>
In-Reply-To: <489271@nixpkgs.nixlore.dev>
References: <489271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489271#issuecomment-3891150385
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't look like I'm getting that last part of the logs about CMake configuration errors, but I do get:

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/zcxmjzqg1fy2cvaj5k3hpsz938yp0d7d-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/test_submodules.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/00k8ksfy5bp2lj2mazd8v0h51c68xy8l-support-taskflow-3.11.0.patch
patching file CMakeLists.txt
applying patch /nix/store/jf6j5ww4kv80fh38g0vsfdyc38lviq92-support-taskflow-4.0.0.patch
patching file CMakeLists.txt
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[32m*** [1mscikit-build-core 0.11.5[0m using [34mCMake 4.1.2[39m[0m [31m(wheel)[0m
[32m***[0m [1mConfiguring CMake...[0m
loading initial cache file /nix/var/nix/builds/nix-4086-2848911734/tmpoz4ux2w1/build/CMakeInit.txt
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- CMAKE_AR="/nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/ar" ; CMAKE_C_COMPILER_AR="CMAKE_C_COMPILER_AR-NOTFOUND" ; CMAKE_CXX_COMPILER_AR="CMAKE_CXX_COMPILER_AR-NOTFOUND"
-- CMAKE_RANLIB="/nix/store/z0dmrxbgqi98f7n8ljza91y5qazdyhcp-clang-wrapper-21.1.8/bin/ranlib" ; CMAKE_C_COMPILER_RANLIB="CMAKE_C_COMPILER_RANLIB-NOTFOUND" ; CMAKE_CXX_COMPILER_RANLIB="CMAKE_CXX_COMPILER_RANLIB-NOTFOUND"
-- Found Python: /nix/store/qzgxkh5rnlswnj5ywhag0djwvn83kr3r-python3-3.13.11/bin/python3.13 (found version "3.13.11") found components: Interpreter Development.Module
-- Check CPU architecture is x64
-- Check CPU architecture is x64 - no
-- Check CPU architecture is x86
-- Check CPU architecture is x86 - no
-- Taskflow found. Headers: /nix/store/02b78v62sj9q614qxhafjf1ab2njzvpx-taskflow-4.0.0/include/
-- Using system supplied version of Taskflow
-- Using system supplied version of rapidfuzz-cpp
-- Performing Test HAVE_CXX_ATOMICS_INT_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_INT_WITHOUT_LIB - Failed
-- Performing Test HAVE_CXX_ATOMICS_SIZE_T_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_SIZE_T_WITHOUT_LIB - Failed
-- Performing Test HAVE_CXX_ATOMICS_VOID_PTR_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_VOID_PTR_WITHOUT_LIB - Failed
-- Performing Test HAVE_CXX_ATOMICS_UNSIGNED_WITHOUT_LIB
-- Performing Test HAVE_CXX_ATOMICS_UNSIGNED_WITHOUT_LIB - Failed
-- Performing Test HAVE_CXX_ATOMICS_UINT64_WITHOUT_LIB
-- Performin
```
