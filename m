From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-graphics-compiler: 2.30.1 -> 2.34.4
Date: Fri, 24 Apr 2026 18:31:45 +0000
Message-ID: <513112.c4315435034@nixpkgs.nixlore.dev>
In-Reply-To: <513112@nixpkgs.nixlore.dev>
References: <513112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513112#issuecomment-4315435034
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513112`
Commit: [`b14dff05683acde19fefc1a90347301d4e1b9b06`](https://github.com/NixOS/nixpkgs/commit/b14dff05683acde19fefc1a90347301d4e1b9b06) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b14dff05683acde19fefc1a90347301d4e1b9b06..pull/513112/head))
Merge: [`9cdeba93a8a45e85d255da31b16609673bb8ffd2`](https://github.com/NixOS/nixpkgs/commit/9cdeba93a8a45e85d255da31b16609673bb8ffd2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/24899219758

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- intel-compute-runtime
- intel-compute-runtime-legacy1
- intel-compute-runtime-legacy1.drivers
- intel-compute-runtime.drivers
- intel-llvm

  :white_check_mark: 1 package built:

- intel-graphics-compiler

---

Error logs: `x86_64-linux`

intel-compute-runtime
<pre>[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_memory_manager.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/um_km_data_translator.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/create_um_km_data_translator.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/wddm_interface.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_memory_operations_handler.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_memory_operations_handler_create.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_residency_allocations_container.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_residency_controller.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/init_context_private_data.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/wddm_debug_interface.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/wddm_features_extra.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/adapter_factory_create_dxcore.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/power_settings_stub.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/trim_callback_stub.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/sys_calls_wrapper_drm_or_wddm.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/perf_wddm.cpp.o
[ 27%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/sku_info/operations/windows/sku_info_receiver.cpp.o
[ 27%] Linking CXX static library ../../lib/libneo_shared.a
[ 27%] Built target neo_shared
make: *** [Makefile:156: all] Error 2</pre>

intel-compute-runtime-legacy1
<pre>[ 22%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_memory_manager.cpp.o
[ 22%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/um_km_data_translator.cpp.o
[ 22%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/create_um_km_data_translator.cpp.o
[ 22%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/wddm_interface.cpp.o
[ 22%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_memory_operations_handler.cpp.o
[ 22%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_memory_operations_handler_create.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_residency_allocations_container.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm_residency_controller.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/init_context_private_data.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/wddm_debug_interface.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/dll/wddm/wddm_create.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/adapter_factory_create_dxcore.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/power_settings_stub.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/trim_callback_stub.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/sys_calls_wrapper_drm_or_wddm.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/os_interface/windows/wddm/perf_wddm.cpp.o
[ 23%] Building CXX object shared/source/CMakeFiles/neo_shared.dir/sku_info/operations/windows/sku_info_receiver.cpp.o
[ 23%] Linking CXX static library ../../lib/libneo_shared.a
[ 23%] Built target neo_shared
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- intel-graphics-compiler

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
