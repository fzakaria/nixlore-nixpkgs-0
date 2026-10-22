From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.6.0 -> 4.7.0
Date: Thu, 22 Oct 2026 11:50:47 +0000
Message-ID: <564546.c6340034055@nixpkgs.nixlore.dev>
In-Reply-To: <564546@nixpkgs.nixlore.dev>
References: <564546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564546#issuecomment-6340034055
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564546`
Commit: `98a6c4acea284040bd2e5e10cd7e1c8fde20c36d`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python314Packages.lightgbm

  ✅ 2 packages built:

- lightgbm
- python313Packages.lightgbm

---
### `aarch64-linux`

  ✅ 3 packages built:

- lightgbm
- python314Packages.lightgbm
- python313Packages.lightgbm

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- lightgbm

  ✅ 2 packages built:

- python314Packages.lightgbm
- python313Packages.lightgbm

---

python314Packages.lightgbm
<pre>                 from /build/lightgbm-4.7.0/external_libs/compute/include/boost/compute/cl.hpp:19,
                 from /build/lightgbm-4.7.0/external_libs/compute/include/boost/compute/config.hpp:16,
                 from /build/lightgbm-4.7.0/external_libs/compute/include/boost/compute/buffer.hpp:14,
                 from /build/lightgbm-4.7.0/external_libs/compute/include/boost/compute/core.hpp:18,
                 from /build/lightgbm-4.7.0/src/treelearner/gpu_tree_learner.h:34,
                 from /build/lightgbm-4.7.0/src/treelearner/linear_tree_learner.h:15,
                 from /build/lightgbm-4.7.0/src/treelearner/linear_tree_learner.cpp:6:
/nix/store/n222hrcmvnkxfpaw2nxg0378ldhh2bmf-opencl-headers-2026.05.29/include/CL/cl_version.h:22:104: note: ‘#pragma message: cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 310 (OpenCL 3.1)’
   22 | #pragma message(&quot;cl_version.h: CL_TARGET_OPENCL_VERSION is not defined. Defaulting to 310 (OpenCL 3.1)&quot;)
      |                                                                                                        ^

[38/41] Building CXX object CMakeFiles/lightgbm_objs.dir/src/io/bin.cpp.o
[39/41] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/serial_tree_learner.cpp.o
[40/41] Building CXX object CMakeFiles/lightgbm_objs.dir/src/treelearner/feature_histogram.cpp.o
ninja: build stopped: subcommand failed.

*** CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

lightgbm
<pre>In file included from /nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/config.h:22:
In file included from /nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/utils/common.h:11:
/nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/utils/openmp_wrapper.h:22:10: fatal error: &#x27;omp.h&#x27; file not found
   22 | #include &lt;omp.h&gt;
      |          ^~~~~~~
In file included from /nix/var/nix/builds/nix-40173-3286051001/source/src/c_api.cpp:9:
In file included from /nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/boosting.h:9:
In file included from /nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/config.h:22:
In file included from /nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/utils/common.h:11:
/nix/var/nix/builds/nix-40173-3286051001/source/include/LightGBM/utils/openmp_wrapper.h:22:10: fatal error: &#x27;omp.h&#x27; file not found
   22 | #include &lt;omp.h&gt;
      |          ^~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/lightgbm_objs.dir/build.make:79: CMakeFiles/lightgbm_objs.dir/src/boosting/boosting.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:122: CMakeFiles/lightgbm_objs.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
1 error generated.
make[2]: *** [CMakeFiles/lightgbm_capi_objs.dir/build.make:79: CMakeFiles/lightgbm_capi_objs.dir/src/c_api.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:187: CMakeFiles/lightgbm_capi_objs.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
