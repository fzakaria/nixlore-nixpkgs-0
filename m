From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lief
Date: Mon, 15 Sep 2025 10:52:15 +0000
Message-ID: <443121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443121
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

nix-build -A lief

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306925501

### Relevant log output
```console
/build/source/api/python /build/source/build
* Building wheel...
[green]LIEF Version: 0.16.6
2025-09-15 10:50:16,297 - scikit_build_core - INFO - RUN: /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/bin/cmake -E capabilities
2025-09-15 10:50:16,324 - scikit_build_core - INFO - CMake version: 3.31.7
*** scikit-build-core 0.11.5 using CMake 3.31.7 (wheel)
2025-09-15 10:50:16,325 - scikit_build_core - INFO - Implementation: cpython linux on x86_64
2025-09-15 10:50:16,330 - scikit_build_core - INFO - Build directory: /build/tmpgufid51l/build
*** Configuring CMake...
2025-09-15 10:50:16,333 - scikit_build_core - DEBUG - cmake.modules: []
2025-09-15 10:50:16,334 - scikit_build_core - DEBUG - cmake.prefix: []
2025-09-15 10:50:16,336 - scikit_build_core - DEBUG - cmake.root: {}
2025-09-15 10:50:16,336 - scikit_build_core - DEBUG - SITE_PACKAGES: /nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/lib/python3.13/site-packages
2025-09-15 10:50:16,336 - scikit_build_core - DEBUG - Extra SITE_PACKAGES: /nix/store/p68kgmwr6j3a7j817m51x71anlyqdqmm-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages
2025-09-15 10:50:16,336 - scikit_build_core - DEBUG - PATH: ['/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/site-packages', '/nix/store/fn40a7c6k7x1wilp0d9ff5bybxknrz8w-python3.13-build-1.3.0/lib/python3.13/site-packages', '/nix/store/wjncbjj9g21a04ms4p3k2p7dhdik86yy-python3.13-packaging-25.0/lib/python3.13/site-packages', '/nix/store/g5f076y19h1z7gbggv0kg3ssm0llqmzy-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages', '/nix/store/8013rhlkr0hqp10ym3m1fj064qv945d6-python3.13-pathspec-0.12.1/lib/python3.13/site-packages', '/nix/store/bkj7cdvjqy2fhp2ymnrm3jc1cancmy69-python3.13-pip-25.0.1/lib/python3.13/site-packages', '/nix/store/1bz0mpj234bg0fgrm64nqyds6w3x7i72-python3.13-pydantic-2.11.7/lib/python3.13/site-packages', '/nix/store/rr74lm96ay1pb6ms5kjh2cxq80pz19rb-python3.13-annotated-types-0.7.0/lib/python3.13/site-packages', '/nix/store/4w6ln0321ls00a9abmadj4zqgmjl5v0c-python3.13-pydantic-core-2.33.2/lib/python3.13/site-packages', '/nix/store/ma47j6ifsckcbyz6x4ibnv6k3ld82q9q-python3.13-typing-extensions-4.14.1/lib/python3.13/site-packages', '/nix/store/wwkgiw9hm0vbbxzxm008zlh5zd67hgdz-python3.13-typing-inspection-0.4.1/lib/python3.13/site-packages', '/nix/store/p68kgmwr6j3a7j817m51x71anlyqdqmm-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages', '/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python313.zip', '/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13', '/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/lib-dynload', '/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/lib/python3.13/site-packages']
2025-09-15 10:50:16,344 - scikit_build_core - DEBUG - Default generator: Ninja
2025-09-15 10:50:16,345 - scikit_build_core - INFO - RUN: /nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1/bin/ninja --version
2025-09-15 10:50:16,348 - scikit_build_core - INFO - Ninja version: 1.13.1
2025-09-15 10:50:16,348 - scikit_build_core - DEBUG - CMAKE_GENERATOR: Using ninja: /nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1/bin/ninja
2025-09-15 10:50:16,349 - scikit_build_core - DEBUG - /build/tmpgufid51l/build/CMakeInit.txt:
  set(SKBUILD [===[2]===] CACHE STRING "" FORCE)
  set(SKBUILD_CORE_VERSION [===[0.11.5]===] CACHE STRING "" FORCE)
  set(SKBUILD_PROJECT_NAME [===[lief]===] CACHE STRING "" FORCE)
  set(SKBUILD_PROJECT_VERSION [===[0.16.6]===] CACHE STRING "" FORCE)
  set(SKBUILD_PROJECT_VERSION_FULL [===[0.16.6]===] CACHE STRING "" FORCE)
  set(PYTHON_EXECUTABLE [===[/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/bin/python3.13]===] CACHE PATH "" FORCE)
  set(PYTHON_INCLUDE_DIR [===[/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/include/python3.13]===] CACHE PATH "" FORCE)
  set(PYTHON_LIBRARY [===[/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/libpython3.13.so]===] CACHE PATH "" FORCE)
  set(Python_EXECUTABLE [===[/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/bin/python3.13]===] CACHE PATH "" FORCE)
  set(Python_ROOT_DIR [===[/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env]===] CACHE PATH "" FORCE)
  set(Python_INCLUDE_DIR [===[/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/include/python3.13]===] CACHE PATH "" FORCE)
  set(Python_FIND_REGISTRY [===[NEVER]===] CACHE STRING "" FORCE)
  set(Python3_EXECUTABLE [===[/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/bin/python3.13]===] CACHE PATH "" FORCE)
  set(Python3_ROOT_DIR [===[/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env]===] CACHE PATH "" FORCE)
  set(Python3_INCLUDE_DIR [===[/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/include/python3.13]===] CACHE PATH "" FORCE)
  set(Python3_FIND_REGISTRY [===[NEVER]===] CACHE STRING "" FORCE)
  set(SKBUILD_SOABI [===[cpython-313-x86_64-linux-gnu]===] CACHE STRING "" FORCE)
  set(SKBUILD_SABI_COMPONENT [===[]===] CACHE STRING "" FORCE)
  set(SKBUILD_SABI_VERSION [===[]===] CACHE STRING "" FORCE)
  set(SKBUILD_PLATLIB_DIR [===[/build/tmpgufid51l/wheel/platlib]===] CACHE PATH "" FORCE)
  set(SKBUILD_DATA_DIR [===[/build/tmpgufid51l/wheel/data]===] CACHE PATH "" FORCE)
  set(SKBUILD_HEADERS_DIR [===[/build/tmpgufid51l/wheel/headers]===] CACHE PATH "" FORCE)
  set(SKBUILD_SCRIPTS_DIR [===[/build/tmpgufid51l/wheel/scripts]===] CACHE PATH "" FORCE)
  set(SKBUILD_NULL_DIR [===[/build/tmpgufid51l/wheel/null]===] CACHE PATH "" FORCE)
  set(SKBUILD_METADATA_DIR [===[/build/tmpgufid51l/wheel/metadata]===] CACHE PATH "" FORCE)
  set(SKBUILD_STATE [===[wheel]===] CACHE STRING "" FORCE)
  set(CMAKE_PREFIX_PATH [===[/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/lib/python3.13/site-packages;/nix/store/p68kgmwr6j3a7j817m51x71anlyqdqmm-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages]===] CACHE PATH "" FORCE)
  set(CMAKE_FIND_ROOT_PATH_MODE_PACKAGE "BOTH" CACHE PATH "")
2025-09-15 10:50:16,349 - scikit_build_core - DEBUG - RUNENV:
  AR='ar'
  AS='as'
  CC='gcc'
  CMAKE_BUILD_PARALLEL_LEVEL='12'
  CMAKE_GENERATOR='Ninja'
  CMAKE_INCLUDE_PATH='/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/include'
  CMAKE_LIBRARY_PATH='/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib'
  CONFIG_SHELL='/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash'
  CTEST_OUTPUT_ON_FAILURE='1'
  CTEST_PARALLEL_LEVEL='12'
  CXX='g++'
  DETERMINISTIC_BUILD='1'
  GZIP_NO_TIMESTAMPS='1'
  HOME='/homeless-shelter'
  HOST_PATH='/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin:/nix/store/fn40a7c6k7x1wilp0d9ff5bybxknrz8w-python3.13-build-1.3.0/bin:/nix/store/bkj7cdvjqy2fhp2ymnrm3jc1cancmy69-python3.13-pip-25.0.1/bin:/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin:/nix/store/l964krgbp613d5jxga2vy5qdssj7zfzj-findutils-4.10.0/bin:/nix/store/s2fvny566vls74p4qm9v3fdqd741fh3f-diffutils-3.12/bin:/nix/store/pmhkmqy0vxk47r6ndh0azybhf6gs6k25-gnused-4.9/bin:/nix/store/vlckk0vnmawq9wwh7ndkrwxlpv4h29yh-gnugrep-3.12/bin:/nix/store/03nvbw411p097h6yxjghc33rbcrjfb9d-gawk-5.3.2/bin:/nix/store/8av8pfs7bnyc6hqj764ns4z1fnr9bva1-gnutar-1.35/bin:/nix/store/8gsxxh82rf957ffbsk0q9670nhvl5lia-gzip-1.14/bin:/nix/store/6yjb3zdj448rm8qsmpiq3f67kvj5683a-bzip2-1.0.8-bin/bin:/nix/store/aqdvlkh0jdwkc22hh5vr9sl6qlw5ha74-gnumake-4.4.1/bin:/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin:/nix/store/856i1ajaci3kmmp15rifacfz3jvn5l3q-patch-2.8/bin:/nix/store/y9kgzp85ykrhd7l691w4djx121qygy68-xz-5.8.1-bin/bin:/nix/store/v40ijzz8p2fpk9ihjck3a1ncqaqfmn3c-file-5.45/bin'
  LC_CTYPE='C.UTF-8'
  LD='ld'
  NIXPKGS_CMAKE_PREFIX_PATH='/nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7:/nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1:/nix/store/gx2l0rnp3qcnysdddkg9dqnh2mz6w08k-patchelf-0.15.2:/nix/store/jwjq0fjgn7d00kswhaw2m8hbgws5vbi4-update-autotools-gnu-config-scripts-hook:/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0:/nix/store/l19cddv64i52rhcwahif8sgyrd3mhiqb-binutils-wrapper-2.44:/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7:/nix/store/fn40a7c6k7x1wilp0d9ff5bybxknrz8w-python3.13-build-1.3.0:/nix/store/wjncbjj9g21a04ms4p3k2p7dhdik86yy-python3.13-packaging-25.0:/nix/store/g5f076y19h1z7gbggv0kg3ssm0llqmzy-python3.13-pyproject-hooks-1.2.0:/nix/store/8013rhlkr0hqp10ym3m1fj064qv945d6-python3.13-pathspec-0.12.1:/nix/store/bkj7cdvjqy2fhp2ymnrm3jc1cancmy69-python3.13-pip-25.0.1:/nix/store/1bz0mpj234bg0fgrm64nqyds6w3x7i72-python3.13-pydantic-2.11.7:/nix/store/rr74lm96ay1pb6ms5kjh2cxq80pz19rb-python3.13-annotated-types-0.7.0:/nix/store/4w6ln0321ls00a9abmadj4zqgmjl5v0c-python3.13-pydantic-core-2.33.2:/nix/store/ma47j6ifsckcbyz6x4ibnv6k3ld82q9q-python3.13-typing-extensions-4.14.1:/nix/store/wwkgiw9hm0vbbxzxm008zlh5zd67hgdz-python3.13-typing-inspection-0.4.1:/nix/store/p68kgmwr6j3a7j817m51x71anlyqdqmm-python3.13-scikit-build-core-0.11.5'
  NIX_BINTOOLS='/nix/store/l19cddv64i52rhcwahif8sgyrd3mhiqb-binutils-wrapper-2.44'
  NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu='1'
  NIX_BUILD_CORES='12'
  NIX_BUILD_TOP='/build'
  NIX_CC='/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0'
  NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu='1'
  NIX_CFLAGS_COMPILE=' -frandom-seed=1r0hbrx9s6 -isystem /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/include -isystem /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/include'
  NIX_ENFORCE_NO_NATIVE='1'
  NIX_ENFORCE_PURITY='1'
  NIX_HARDENING_ENABLE='bindnow format fortify fortify3 pic relro stackclashprotection stackprotector strictoverflow zerocallusedregs'
  NIX_LDFLAGS='-rpath /nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/lib  -L/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib -L/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib'
  NIX_LOG_FD='2'
  NIX_SSL_CERT_FILE='/no-cert-file.crt'
  NIX_STORE='/nix/store'
  NM='nm'
  OBJCOPY='objcopy'
  OBJDUMP='objdump'
  OLDPWD='/build/source/build'
  PATH='/nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/bin:/nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1/bin:/nix/store/gx2l0rnp3qcnysdddkg9dqnh2mz6w08k-patchelf-0.15.2/bin:/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin:/nix/store/82kmz7r96navanrc2fgckh2bamiqrgsw-gcc-14.3.0/bin:/nix/store/4jxivbjpr86wmsziqlf7iljlwjlxz8bh-glibc-2.40-66-bin/bin:/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin:/nix/store/l19cddv64i52rhcwahif8sgyrd3mhiqb-binutils-wrapper-2.44/bin:/nix/store/c43ry7z24x3jhnjlj4gpay8a4g2p3x1h-binutils-2.44/bin:/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin:/nix/store/fn40a7c6k7x1wilp0d9ff5bybxknrz8w-python3.13-build-1.3.0/bin:/nix/store/bkj7cdvjqy2fhp2ymnrm3jc1cancmy69-python3.13-pip-25.0.1/bin:/nix/store/8ksax0a2mxglr5hlkj2dzl556jx7xqn5-coreutils-9.7/bin:/nix/store/l964krgbp613d5jxga2vy5qdssj7zfzj-findutils-4.10.0/bin:/nix/store/s2fvny566vls74p4qm9v3fdqd741fh3f-diffutils-3.12/bin:/nix/store/pmhkmqy0vxk47r6ndh0azybhf6gs6k25-gnused-4.9/bin:/nix/store/vlckk0vnmawq9wwh7ndkrwxlpv4h29yh-gnugrep-3.12/bin:/nix/store/03nvbw411p097h6yxjghc33rbcrjfb9d-gawk-5.3.2/bin:/nix/store/8av8pfs7bnyc6hqj764ns4z1fnr9bva1-gnutar-1.35/bin:/nix/store/8gsxxh82rf957ffbsk0q9670nhvl5lia-gzip-1.14/bin:/nix/store/6yjb3zdj448rm8qsmpiq3f67kvj5683a-bzip2-1.0.8-bin/bin:/nix/store/aqdvlkh0jdwkc22hh5vr9sl6qlw5ha74-gnumake-4.4.1/bin:/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin:/nix/store/856i1ajaci3kmmp15rifacfz3jvn5l3q-patch-2.8/bin:/nix/store/y9kgzp85ykrhd7l691w4djx121qygy68-xz-5.8.1-bin/bin:/nix/store/v40ijzz8p2fpk9ihjck3a1ncqaqfmn3c-file-5.45/bin'
  PWD='/build/source/api/python'
  PYTHONHASHSEED='0'
  PYTHONNOUSERSITE='true'
  PYTHONPATH='/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/site-packages:/nix/store/fn40a7c6k7x1wilp0d9ff5bybxknrz8w-python3.13-build-1.3.0/lib/python3.13/site-packages:/nix/store/wjncbjj9g21a04ms4p3k2p7dhdik86yy-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/g5f076y19h1z7gbggv0kg3ssm0llqmzy-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages:/nix/store/8013rhlkr0hqp10ym3m1fj064qv945d6-python3.13-pathspec-0.12.1/lib/python3.13/site-packages:/nix/store/bkj7cdvjqy2fhp2ymnrm3jc1cancmy69-python3.13-pip-25.0.1/lib/python3.13/site-packages:/nix/store/1bz0mpj234bg0fgrm64nqyds6w3x7i72-python3.13-pydantic-2.11.7/lib/python3.13/site-packages:/nix/store/rr74lm96ay1pb6ms5kjh2cxq80pz19rb-python3.13-annotated-types-0.7.0/lib/python3.13/site-packages:/nix/store/4w6ln0321ls00a9abmadj4zqgmjl5v0c-python3.13-pydantic-core-2.33.2/lib/python3.13/site-packages:/nix/store/ma47j6ifsckcbyz6x4ibnv6k3ld82q9q-python3.13-typing-extensions-4.14.1/lib/python3.13/site-packages:/nix/store/wwkgiw9hm0vbbxzxm008zlh5zd67hgdz-python3.13-typing-inspection-0.4.1/lib/python3.13/site-packages:/nix/store/p68kgmwr6j3a7j817m51x71anlyqdqmm-python3.13-scikit-build-core-0.11.5/lib/python3.13/site-packages'
  RANLIB='ranlib'
  READELF='readelf'
  SHELL='/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash'
  SHLVL='1'
  SIZE='size'
  SKBUILD_CMAKE_ARGS='-DBUILD_SHARED_LIBS:BOOL=TRUE'
  SOURCE_DATE_EPOCH='315532800'
  SSL_CERT_FILE='/no-cert-file.crt'
  STRINGS='strings'
  STRIP='strip'
  TEMP='/build'
  TEMPDIR='/build'
  TERM='xterm-256color'
  TMP='/build'
  TMPDIR='/build'
  TZ='UTC'
  XDG_DATA_DIRS='/nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/share:/nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1/share:/nix/store/gx2l0rnp3qcnysdddkg9dqnh2mz6w08k-patchelf-0.15.2/share'
  _='/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/bin/python3.13'
  _PYPROJECT_HOOKS_BACKEND_PATH='/build/source/api/python/backend'
  _PYPROJECT_HOOKS_BUILD_BACKEND='setup'
  _PYTHON_HOST_PLATFORM='linux-x86_64'
  _PYTHON_SYSCONFIGDATA_NAME='_sysconfigdata__linux_x86_64-linux-gnu'
  __structuredAttrs=''
  buildInputs='/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7 /nix/store/fn40a7c6k7x1wilp0d9ff5bybxknrz8w-python3.13-build-1.3.0 /nix/store/8013rhlkr0hqp10ym3m1fj064qv945d6-python3.13-pathspec-0.12.1 /nix/store/bkj7cdvjqy2fhp2ymnrm3jc1cancmy69-python3.13-pip-25.0.1 /nix/store/1bz0mpj234bg0fgrm64nqyds6w3x7i72-python3.13-pydantic-2.11.7 /nix/store/p68kgmwr6j3a7j817m51x71anlyqdqmm-python3.13-scikit-build-core-0.11.5'
  builder='/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash'
  cmakeFlags='-GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/share/doc/LIEF -DCMAKE_INSTALL_INFODIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/include -DCMAKE_INSTALL_SBINDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6 -DBUILD_SHARED_LIBS:BOOL=TRUE'
  configureFlags=''
  depsBuildBuild=''
  depsBuildBuildPropagated=''
  depsBuildTarget=''
  depsBuildTargetPropagated=''
  depsHostHost=''
  depsHostHostPropagated=''
  depsTargetTarget=''
  depsTargetTargetPropagated=''
  doCheck=''
  doInstallCheck=''
  mesonFlags=''
  name='lief-0.16.6'
  nativeBuildInputs='/nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7 /nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1'
  out='/nix/store/1r0hbrx9s64haxk667064p9hx57mrg8a-lief-0.16.6'
  outputs='out py'
  patches=''
  pname='lief'
  postBuild='pushd ../api/python\n/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/bin/python3.13 -m build --no-isolation --wheel --skip-dependency-check --config-setting=--parallel=$NIX_BUILD_CORES\npopd\n'
  postInstall='pushd ../api/python\n/nix/store/r9rmcz8sr85z1i67c70zr44gbwjwn406-python3-3.13.7-env/bin/python3.13 -m pip install --prefix $py dist/*.whl\npopd\n'
  propagatedBuildInputs=''
  propagatedNativeBuildInputs=''
  py='/nix/store/5kyww9n7zlsq705cf35rzkf19bzzlv3k-lief-0.16.6-py'
  shell='/nix/store/q7sqwn7i6w2b67adw0bmix29pxg85x3w-bash-5.3p3/bin/bash'
  src='/nix/store/h05fz9blr1m857ck38zj95cvgiic7jai-source'
  stdenv='/nix/store/jrw7q6v8q74hhv43zgpq7i4jmxj9nwlj-stdenv-linux'
  strictDeps=''
  system='x86_64-linux'
  version='0.16.6'
2025-09-15 10:50:16,349 - scikit_build_core - INFO - RUN: /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/bin/cmake -S/build/source -B/build/tmpgufid51l/build -DCMAKE_BUILD_TYPE:STRING=Release -C/build/tmpgufid51l/build/CMakeInit.txt -DCMAKE_INSTALL_PREFIX=/build/tmpgufid51l/wheel/platlib -DCMAKE_MAKE_PROGRAM=/nix/store/7bgiqc706pzzb1gmwgpzdfg491w4a8nx-ninja-1.13.1/bin/ninja -DBUILD_SHARED_LIBS:BOOL=TRUE
loading initial cache file /build/tmpgufid51l/build/CMakeInit.txt
-- The C compiler identification is GNU 14.3.0
-- The CXX compiler identification is GNU 14.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/95k9rsn1zsw1yvir8mj824ldhf90i4qw-gcc-wrapper-14.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- LIEF 0.16.6
-- Caching: ON
CMake Warning at CMakeLists.txt:81 (message):
  Can't find cache solution


-- Enable JSON support
-- Enable Frozen (C++14 support)
-- CMAKE_CXX_FLAGS_RELEASE:           -O3 -DNDEBUG
-- CMAKE_CXX_FLAGS_RELWITHDEBINFO:    -O2 -g -DNDEBUG
-- CMAKE_CXX_FLAGS_DEBUG:             -g
-- CMAKE_CXX_FLAGS:
-- CMAKE_CXX_LINK_EXECUTABLE:         <CMAKE_CXX_COMPILER> <FLAGS> <CMAKE_CXX_LINK_FLAGS> <LINK_FLAGS> <OBJECTS> -o <TARGET> <LINK_LIBRARIES>
-- CMAKE_CXX_LINK_FLAGS:
-- CMAKE_EXE_LINKER_FLAGS:
-- CMAKE_EXE_LINKER_FLAGS_RELEASE:
-- CMAKE_SHARED_LINKER_FLAGS:
-- CMAKE_SHARED_LINKER_FLAGS_RELEASE:
-- CMAKE_CXX_LINK_LIBRARY_FILE_FLAG:
-- CMAKE_LINK_LIBRARY_FILE_FLAG:
-- CMAKE_LINK_INTERFACE_LIBRARIES:
-- CMAKE_CXX_IMPLICIT_LINK_LIBRARIES: stdc++;m;gcc_s;gcc;c;gcc_s;gcc
-- CMAKE_SYSTEM_PROCESSOR:            x86_64
-- CMAKE_MSVC_RUNTIME_LIBRARY:
-- Configuration Types:
-- Build Types:         Release
-- Performing Test HAS_ANSI
-- Performing Test HAS_ANSI - Success
-- Configuring done (0.7s)
-- Generating done (0.1s)
-- Build files have been written to: /build/tmpgufid51l/build
*** Building project with Ninja...
2025-09-15 10:50:17,186 - scikit_build_core - DEBUG - RUNENV - changes since last run only:

2025-09-15 10:50:17,186 - scikit_build_core - INFO - RUN: /nix/store/a94d5zmalqava26y3hqsnj5l11l5kl5y-cmake-3.31.7/bin/cmake --build /build/tmpgufid51l/build --target pyLIEF
ninja: error: unknown target 'pyLIEF'

*** CMake build failed

ERROR Backend subprocess exited when trying to invoke build_wheel
```
### Additional context

Tried building `1.17.0`, but I get the same error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.6-xanmod1, NixOS, 25.05 (Warbler), 25.05.20250908.9d1fa9f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.1`
 - nixpkgs: `/nix/store/qk1b2lavj5c35a5y78nvagjbmahrgs95-source`

### Notify maintainers

@Lassulus @GenericNerdyUsername

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/443121
