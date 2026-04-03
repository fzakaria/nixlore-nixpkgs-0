From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulken_beta: 595.44.03 -> 595.44.05
Date: Fri, 03 Apr 2026 16:44:53 +0000
Message-ID: <506341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506341
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

April 2nd, 2026 - Windows 596.10, Linux 595.44.05
- New:
  - [VK_KHR_device_fault](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_device_fault.html)
  - [VK_KHR_shader_abort](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_shader_abort.html)
  - [VK_KHR_shader_constant_data](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_shader_constant_data.html)
  - [VK_EXT_device_memory_report](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_device_memory_report.html)
  - [VK_EXT_primitive_restart_index](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_primitive_restart_index.html)
- Fixes:
  - Fix crash with VK_EXT_descriptor_heap with untyped pointers referencing matrix variable types
  - Fix SPIR-V compiler crash with VK_EXT_descriptor_heap with untyped pointers and 64 bit indexing

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506341
base-commit: 3c2717fdfa31c8ebc2ba16c74debec2992e15d52
