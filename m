From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apache-tvm-ffi: 0.1.14-post1 -> 0.1.15-post0
Date: Sat, 24 Oct 2026 11:04:01 +0000
Message-ID: <578020.c6383429644@nixpkgs.nixlore.dev>
In-Reply-To: <578020@nixpkgs.nixlore.dev>
References: <578020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578020#issuecomment-6383429644
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578020`
Commit: `19dbc7dfc98a0019c80143c335ea634c3f69f0c0`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python313Packages.tilelang

  ✅ 17 packages built:

- python313Packages.apache-tvm-ffi
- python313Packages.nvidia-cudnn-frontend
- python313Packages.flash-attn-4
- python313Packages.quack-kernels
- python313Packages.torch-c-dlpack-ext
- python314Packages.apache-tvm-ffi
- python314Packages.flash-attn-4
- python314Packages.nvidia-cudnn-frontend
- python314Packages.quack-kernels
- python314Packages.torch-c-dlpack-ext
- python313Packages.xgrammar
- python314Packages.xgrammar
- python313Packages.vllm
- python313Packages.vllm-tt-plugin
- python313Packages.torchrl
- python313Packages.kserve
- vllm

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python313Packages.tilelang

  ✅ 12 packages built:

- python313Packages.apache-tvm-ffi
- python313Packages.nvidia-cudnn-frontend
- python314Packages.apache-tvm-ffi
- python313Packages.torch-c-dlpack-ext
- python313Packages.quack-kernels
- python314Packages.flash-attn-4
- python314Packages.torch-c-dlpack-ext
- python314Packages.nvidia-cudnn-frontend
- python314Packages.quack-kernels
- python313Packages.flash-attn-4
- python314Packages.xgrammar
- python313Packages.xgrammar

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python313Packages.tilelang

  ✅ 6 packages built:

- python314Packages.apache-tvm-ffi
- python313Packages.apache-tvm-ffi
- python314Packages.torch-c-dlpack-ext
- python313Packages.torch-c-dlpack-ext
- python314Packages.xgrammar
- python313Packages.xgrammar

---

python313Packages.tilelang
<pre>[646/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/webgpu/op/transpose.cc.o
[647/663] Building CXX object tvm/CMakeFiles/tvm_objs.dir/src/tirx/ir/expr.cc.o
[648/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/simplify.cc.o
[649/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/storage_rewrite.cc.o
[650/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/lower_tile_op.cc.o
[651/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/metal/op/transpose.cc.o
[652/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/vectorize_loop.cc.o
[653/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/thread_storage_sync.cc.o
[654/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/merge_shared_memory_allocations.cc.o
[655/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/lower_thread_allreduce.cc.o
[656/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/metal/codegen/codegen_metal.cc.o
[657/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/tvm_ffi_binder.cc.o
[658/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/transform/inject_pipeline.cc.o
[659/663] Building CXX object tvm/CMakeFiles/tvm_objs.dir/src/tirx/ir/py_functor.cc.o
ninja: build stopped: subcommand failed.

*** CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

python313Packages.tilelang
<pre>      |                                                              ^~~~~~~~~~~~
[565/663] Building CXX object tvm/CMakeFiles/tvm_objs.dir/src/target/z3/z3_prover_on.cc.o
In file included from /build/source/3rdparty/tvm/src/target/z3/z3_prover_on.cc:6:
/nix/store/4xs1kwaimbqzpi6xr9ifyqrwc6bxl8gw-z3-5.1.0-dev/include/z3++.h: In member function ‘z3::expr z3::context::fpa_rounding_mode()’:
/nix/store/4xs1kwaimbqzpi6xr9ifyqrwc6bxl8gw-z3-5.1.0-dev/include/z3++.h:4159:5: warning: control reaches end of non-void function [-Wreturn-type]
 4159 |     }
      |     ^
[639/663] Building CXX object CMakeFiles/tilelang_cython_wrapper.dir/tilelang_cython_wrapper.cpp.o
FAILED: [code=1] CMakeFiles/tilelang_cython_wrapper.dir/tilelang_cython_wrapper.cpp.o
/nix/store/6gj4dzcv6gaxh5raqyrq7jmy605qaj3z-gcc-wrapper-16.2.0/bin/g++ -DCYTHON_PEP489_MULTI_PHASE_INIT=0 -DDMLC_USE_LOGGING_LIBRARY=&quot;&lt;tvm/runtime/logging.h&gt;&quot; -DPy_LIMITED_API=0x03080000 -Dtilelang_cython_wrapper_EXPORTS -isystem /nix/store/1mr1x2jzwwjl67qq90sbj01g7cj6g7vv-python3-3.13.16/include/python3.13 -O3 -DNDEBUG -std=gnu++17 -fPIC -MD -MT CMakeFiles/tilelang_cython_wrapper.dir/tilelang_cython_wrapper.cpp.o -MF CMakeFiles/tilelang_cython_wrapper.dir/tilelang_cython_wrapper.cpp.o.d -o CMakeFiles/tilelang_cython_wrapper.dir/tilelang_cython_wrapper.cpp.o -c /build/source/build/tilelang_cython_wrapper.cpp
/build/source/build/tilelang_cython_wrapper.cpp:70:8: error: #error &quot;Cython 3.3 requires the Python Limited API version to be 3.9 or greater.&quot;
   70 |       #error &quot;Cython 3.3 requires the Python Limited API version to be 3.9 or greater.&quot;
      |        ^~~~~
[659/663] Building CXX object tvm/CMakeFiles/tvm_objs.dir/src/tirx/ir/py_functor.cc.o
ninja: build stopped: subcommand failed.

*** CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---

python313Packages.tilelang
<pre>/nix/var/nix/builds/nix-98081-1424759098/source/src/op/operator.h:169:24: note: overridden virtual function is here
  169 |   virtual TileOperator Clone() const = 0;
      |                        ^
2 warnings generated.
[657/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/webgpu/op/fill.cc.o
In file included from /nix/var/nix/builds/nix-98081-1424759098/source/src/webgpu/op/fill.cc:6:
/nix/var/nix/builds/nix-98081-1424759098/source/src/op/fill.h:40:16: warning: &#x27;Clone&#x27; overrides a member function but is not marked &#x27;override&#x27; [-Winconsistent-missing-override]
   40 |   TileOperator Clone() const;
      |                ^
/nix/var/nix/builds/nix-98081-1424759098/source/src/op/operator.h:169:24: note: overridden virtual function is here
  169 |   virtual TileOperator Clone() const = 0;
      |                        ^
1 warning generated.
[660/663] Building CXX object CMakeFiles/tilelang_objs.dir/src/metal/codegen/codegen_metal.cc.o
ninja: build stopped: subcommand failed.

*** CMake build failed

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
