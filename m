From: "hydrafog" <hydrafog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] kloak: init at 0.5.6-1 + module init
Date: Wed, 29 Oct 2025 12:03:59 +0000
Message-ID: <456709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709
X-GitHub-Login: hydrafog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR adds kloak, a keystroke-level online anonymization kernel designed for wlroots-based Wayland compositors.

kloak is a privacy tool that obfuscates typing behavior by injecting jitter into input events, making keystroke biometrics less effective for user identification. It works by adding random delays to key press and release events, which prevents timing-based fingerprinting of users based on their typing patterns.

**Important**: kloak only works with wlroots-based Wayland compositors (Sway, Hyprland, etc.) and will NOT work with X11.

This PR includes:
- Package derivation at `pkgs/by-name/kl/kloak/package.nix`
- NixOS module at `nixos/modules/services/security/kloak.nix`
- Comprehensive systemd security hardening

Homepage: https://github.com/Whonix/kloak

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin (not applicable - Wayland only)
  - [ ] aarch64-darwin (not applicable - Wayland only)
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`

- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking. (N/A - new package)
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/456709
base-commit: ddf56acbeb53825b79b82c13a657806774bfd137
