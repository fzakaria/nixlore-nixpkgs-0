From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 580.94.18 -> 595.44.02
Date: Mon, 09 Mar 2026 21:46:26 +0000
Message-ID: <498360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498360
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- March 9th, 2026 - Windows 595.84, Linux 595.44.02
- New:
  - descriptorHeapCaptureReplay support
  - Image compression support for multi-planar YCbCr formats
  - DMA-BUF export with DRM format modifiers for YCbCr formats (compression support pending)
- Fixes:
  - VK_EXT_descriptor_heap performance improvements
  - Fix descriptor heap alignment requirements
  - Fix depth image corruption after copy on compute or transfer only queue
  - Use VkRenderingAttachmentInfo.resolveMode correctly for dynamic rendering color resolve
  - Improve device lost behavior from affecting other devices in the instance
  - Fix depth image feedback loop detection in vkCmdSetRenderingInputAttachmentIndices
  - Miscellaneous fixes and improvements for Vulkan video
  - Fix corruption with custom resolve and mutlisample attachment storeOp not being STORE_OP_STORE
  - Fixed an issue with AV1 encoding producing scrambled output on Blackwell GPUs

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498360
base-commit: a094f1ddbcebdde3a6b8ad9f252d7a8251efc6d2
