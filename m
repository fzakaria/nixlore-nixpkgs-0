From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 580.94.13 -> 580.94.16
Date: Sat, 24 Jan 2026 01:16:15 +0000
Message-ID: <483234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483234
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### January 23rd, 2026 - Windows 582.29, Linux 580.94.16

New:
- [Vulkan Roadmap 2026](https://docs.vulkan.org/spec/latest/appendices/roadmap.html#roadmap-2026)
- [VK_EXT_descriptor_heap](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_descriptor_heap.html)
- [VK_EXT_shader_subgroup_partitioned](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_shader_subgroup_partitioned.html)
- [VK_KHR_internally_synchronized_queues](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_internally_synchronized_queues.html)
- [VK_NV_push_constant_bank](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_push_constant_bank.html)

Fixes:
- Increased the maxTexelBufferElements limit to 256M
- Fixed crash with continuous window resize on Linux that sometimes occured
- Fixed GPU exception with some VK_NV_cluster_acceleration_structure use cases
- Fixed hang on Windows with vkWaitForPresent2KHR and VK_KHR_swapchain_maintenance1
- Vulkan video fixes and improvements
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483234
base-commit: ac3f47bb69cb12f999debdc69c900e2d1354f2a9
