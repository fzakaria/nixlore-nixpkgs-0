From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hyprsunset: 0.3.2 -> 0.3.3, add logger as maintainer
Date: Sat, 04 Oct 2025 23:30:53 +0000
Message-ID: <448678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448678
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates hyprsunset to version 0.3.3 which includes fixes and improvements:

## Changes in 0.3.3
- Fix systemd unit install directory
- Fixes scheduling after suspend
- Improve output debug message

See [full changelog](https://github.com/hyprwm/hyprsunset/releases/tag/v0.3.3) for details.

Also adds myself as a maintainer for the package.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/448678
base-commit: 8cb81775aa332e9ad9f9a005429408fef1050eea
