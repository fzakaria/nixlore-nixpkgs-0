From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] esphome: 2026.8.0 -> 2026.9.1 ; esphome-device-builder: 1.14.9 -> 1.24.0; esphome-device-builder.frontend: 0.1.329 -> 0.1.371
Date: Sat, 10 Oct 2026 10:36:44 +0000
Message-ID: <572446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572446
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note: `esphome-device-builder` has dependency on `esphome` and requires it to be <1 release behind. Thus the reason for including it in single pull request

esphome: 2026.8.0 -> 2026.9.1

* diff: https://github.com/esphome/esphome/compare/2026.8.0...2026.9.1
* changelog: https://github.com/esphome/esphome/releases/tag/2026.9.1
*  `ninja` required since 2026.9.0

esphome-device-builder: 1.14.9 -> 1.24.0

* diff: https://github.com/esphome/device-builder/compare/1.14.9...1.24.0
* changelog: https://github.com/esphome/device-builder/releases/tag/1.24.0

esphome-device-builder.frontend: 0.1.329 -> 0.1.371

* diff: https://github.com/esphome/device-builder-frontend/compare/0.1.329...0.1.371
* changelog: https://github.com/esphome/device-builder-frontend/releases#release-0.1.371
* esphome@1.24.0 requires frontend@0.1.368 (https://github.com/esphome/device-builder/blob/1.24.0/pyproject.toml#L15)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572446
base-commit: fc41caeed0728ff56008de374eed680698ea3a87
