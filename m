From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 580.95.05 -> 580.105.08 (x86_64 only)
Date: Wed, 05 Nov 2025 11:35:32 +0000
Message-ID: <458794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458794
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no production driver for aarch64 , so aarch64 remains at previous version.

I had to pull 66260cc8c48f38529c559ce9529d9398bc8d4837 to be able to nix fmt this- seems we've an issue on nixos-unstable branch with formatter.

Last PR for package:
- https://github.com/NixOS/nixpkgs/pull/447538#issue-3470315329

Release details:
- https://www.nvidia.com/en-us/drivers/details/257493/
```
- Added a new environment variable, CUDA_DISABLE_PERF_BOOST, to allow for disabling the default behavior of boosting the GPU to a higher power state when running CUDA applications. Setting this environment variable to '1' will disable the boost.
- Fixed an issue that caused the vfio-pci module to soft lockup after powering off a VM with passed-through NVIDIA GPUs.
- Fixed a recent regression which prevented HDMI FRL from working after hot unplugging and replugging a display.
- Fixed a bug that caused Rage2 to crash when loading the game menu:
https://forums.developer.nvidia.com/t/rage-2-crashes-when-entering-the-map-seems-nvidia-specific-problem/169063
- Fixed a bug that caused Metro Exodus EE to crash:
https://forums.developer.nvidia.com/t/580-release-feedback-discussion/341205/53
- Fixed a bug that allowed VRR to be enabled on some modes where it isn't actually possible, leading to a black screen.
- Fixed a bug that could cause some HDMI displays to remain blank after unplugging and re-plugging the display.
- Fixed an issue that would prevent large resolution or high refresh rate modes like 7680x2160p@240hz from being available when using HDMI FRL or DisplayPort.
```
https://github.com/user-attachments/assets/e0556c2b-7402-4855-a342-5cbb74d6b5d6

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458794
base-commit: eaa6f93b805ed8bda2377b061f8e9c8a8bee0f60
