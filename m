From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages.nvidiaPackages.production: 595.112.07 -> 620.73.04
Date: Thu, 05 Nov 2026 16:49:24 +0000
Message-ID: <583684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583684
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Improved performance of explicit synchronization in high-framerate benchmarks on Wayland.
- Fixed a regression, introduced in the 595.xx driver series, which caused Assassin's Creed Shadows to hang with Vulkan device lost errors at certain scenes: https://forums.developer.nvidia.com/t/595-release-feedback-discussion/362561/140.
- Added OpenGL visual indicator (__GL_SHOW_GRAPHICS_OSD) support to all Vulkan backends, including Wayland and direct-to-display.
- Fixed corruption and flickering seen with Vulkan applications under Wayland when using __VK_ENABLE_DEVICE_GROUPS on multi-GPU systems.
- Fixed intermittent crashes in Final Fantasy VII Rebirth with VKD3D_CONFIG=descriptor_heap.
- Fixed some bugs that interfered with the minimumIntervalUs frame rate limit in VK_NV_low_latency2 when frame generation is enabled.
- Fixed a bug that could cause a kernel crash when using the open GPU kernel modules on NUMA systems where some nodes had no memory.
- Fixed an 'invalid head number' error that could appear when VT switching away from the X server: https://forums.developer.nvidia.com/t/590-release-feedback-discussion/353310/120.
- Fixed a bug that could cause nvidia-installer to install libraries outside of the dynamic loader search path in some situations.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583684
base-commit: 86831c18e73948e0192b39fa37d9bea565a88019
