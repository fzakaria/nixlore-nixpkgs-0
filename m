From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 595.44.06 -> 595.44.08
Date: Fri, 08 May 2026 21:00:42 +0000
Message-ID: <518185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518185
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- May 15th, 2026 - Windows 596.54, Linux 595.44.08
  - New:
    - [VK_NV_cooperative_matrix_decode_vector](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_cooperative_matrix_decode_vector.html)
  - Fixes:
    - Fix descriptor buffer capture/replay with API streams that include buffer views
    - Detect and return device lost conditions from vkGetSemaphoreCounterValue
- May 7th, 2026 - Windows 596.50, Linux 595.44.07
  - New:
    - [VK_KHR_opacity_micromap](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_KHR_opacity_micromap.html)
    - [VK_EXT_shader_split_barrier](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_EXT_shader_split_barrier.html)
  - Fixes:
    - Fix performance issue when multiple CPU waiters are waiting on the same VkSemaphore
    - Fix descriptor heap inheritence with compute secondary command buffers
    - Fix VK_IMAGE_CREATE_ALIAS_SINGLE_LAYER_DESCRIPTOR_BIT_KHR not working as expected for layered views of non-layered images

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518185
base-commit: 909bff75b458ae0b7d8497eb2383a5ff61dfb91a
