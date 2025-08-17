From: "ttrssreal" <ttrssreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: darwin support
Date: Sun, 17 Aug 2025 12:46:51 +0000
Message-ID: <434303.c3194364954@nixpkgs.nixlore.dev>
In-Reply-To: <434303@nixpkgs.nixlore.dev>
References: <434303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434303#issuecomment-3194364954
X-GitHub-Login: ttrssreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434303`

Logs: https://github.com/ttrssreal/nixpkgs-review-gha/actions/runs/17020159708

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- angle
- ladybird

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- angle
- ladybird

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- angle

---

Error logs: `x86_64-darwin`

angle
<pre>Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[789/1183] CXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/vk_resource.o
Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[790/1183] CXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/vk_utils.o
Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[791/1183] OBJCXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/DisplayVkMac.o
Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[792/1183] AR obj/libangle_image_util.a
[793/1183] AR obj/third_party/vulkan-loader/src/libvulkan.a
[794/1183] OBJCXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/IOSurfaceSurfaceVkMac.o
Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[795/1183] SOLINK libVkICD_mock_icd.dylib libVkICD_mock_icd.dylib.TOC
FAILED: libVkICD_mock_icd.dylib libVkICD_mock_icd.dylib.TOC
TOOL_VERSION=1755428393 ../../build/toolchain/apple/linker_driver.py -Wcrl,otoolpath,/nix/store/cv9mkbgidzw7hmk1mfr5dj6f73z7din1-apple-sdk-15.2/Toolchains/XcodeDefault.xctoolchain/usr/bin/otool -Wcrl,nmpath,/nix/store/cv9mkbgidzw7hmk1mfr5dj6f73z7din1-apple-sdk-15.2/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm -Wcrl,tocname,"./libVkICD_mock_icd.dylib.TOC" -Wcrl,driver,../../../../../store/zzwkn6pg7npgnxwwzxad9z5vzizc2i2x-angle-clang-llvm-join/bin/clang++ -Wcrl,strippath,/nix/store/cv9mkbgidzw7hmk1mfr5dj6f73z7din1-apple-sdk-15.2/Toolchains/XcodeDefault.xctoolchain/usr/bin/strip -Wcrl,installnametoolpath,../../../../../store/zzwkn6pg7npgnxwwzxad9z5vzizc2i2x-angle-clang-llvm-join/bin/llvm-install-name-tool -shared -Wl,--no-warn-duplicate-rpath -Wl,-no_warn_duplicate_libraries -fuse-ld=lld -Wl,-fatal_warnings -Wl,--icf=all -Wl,--color-diagnostics -Wl,--strict-auto-link -Wl,--no-call-graph-profile-sort --target=x86_64-apple-macos -no-canonical-prefixes -Wl,-dead_strip -nostdlib++ -isysroot ../../../../../store/cv9mkbgidzw7hmk1mfr5dj6f73z7din1-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.2.sdk -mmacos-version-min=12.0 -Wl,-ObjC -o "./libVkICD_mock_icd.dylib" "@./libVkICD_mock_icd.dylib.rsp"
/bin/sh: ../../build/toolchain/apple/linker_driver.py: /usr/bin/env: bad interpreter: Operation not permitted
[796/1183] OBJCXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/WindowSurfaceVkMac.o
Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[797/1183] CXX obj/third_party/vulkan_memory_allocator/vulkan_memory_allocator/vma.o
Warning: supplying the --target x86_64-apple-macos != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- angle

---

Error logs: `aarch64-darwin`

angle
<pre>Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[787/1182] CXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/vk_resource.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[788/1182] CXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/vk_renderer.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[789/1182] CXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/vk_utils.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[790/1182] OBJCXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/DisplayVkMac.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[791/1182] AR obj/libangle_image_util.a
[792/1182] AR obj/third_party/vulkan-loader/src/libvulkan.a
[793/1182] SOLINK libVkICD_mock_icd.dylib libVkICD_mock_icd.dylib.TOC
FAILED: libVkICD_mock_icd.dylib libVkICD_mock_icd.dylib.TOC
TOOL_VERSION=1755428284 ../../build/toolchain/apple/linker_driver.py -Wcrl,otoolpath,/nix/store/zm6nfi7l8yq7s0i3m52pxj00nr3n76j5-apple-sdk-15.2/Toolchains/XcodeDefault.xctoolchain/usr/bin/otool -Wcrl,nmpath,/nix/store/zm6nfi7l8yq7s0i3m52pxj00nr3n76j5-apple-sdk-15.2/Toolchains/XcodeDefault.xctoolchain/usr/bin/nm -Wcrl,tocname,"./libVkICD_mock_icd.dylib.TOC" -Wcrl,driver,../../../../../store/r9m4n9l3wz6rdzy6l0xs01fzl82iwmiy-angle-clang-llvm-join/bin/clang++ -Wcrl,strippath,/nix/store/zm6nfi7l8yq7s0i3m52pxj00nr3n76j5-apple-sdk-15.2/Toolchains/XcodeDefault.xctoolchain/usr/bin/strip -Wcrl,installnametoolpath,../../../../../store/r9m4n9l3wz6rdzy6l0xs01fzl82iwmiy-angle-clang-llvm-join/bin/llvm-install-name-tool -shared -Wl,--no-warn-duplicate-rpath -Wl,-no_warn_duplicate_libraries -fuse-ld=lld -Wl,-fatal_warnings -Wl,--icf=all -Wl,--color-diagnostics -Wl,--strict-auto-link -Wl,--no-call-graph-profile-sort --target=arm64-apple-macos -Wl,-mllvm,-enable-machine-outliner=never -no-canonical-prefixes -Wl,-dead_strip -nostdlib++ -isysroot ../../../../../store/zm6nfi7l8yq7s0i3m52pxj00nr3n76j5-apple-sdk-15.2/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.2.sdk -mmacos-version-min=12.0 -Wl,-ObjC -o "./libVkICD_mock_icd.dylib" "@./libVkICD_mock_icd.dylib.rsp"
/bin/sh: ../../build/toolchain/apple/linker_driver.py: /usr/bin/env: bad interpreter: Operation not permitted
[794/1182] OBJCXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/IOSurfaceSurfaceVkMac.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
[795/1182] OBJCXX obj/src/libANGLE/renderer/vulkan/angle_vulkan_backend/WindowSurfaceVkMac.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
ninja: build stopped: subcommand failed.</pre>
