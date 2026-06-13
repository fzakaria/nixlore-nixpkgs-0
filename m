From: "kayskayskays" <kayskayskays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cocoa-archive: init at 0.1.0
Date: Sat, 13 Jun 2026 15:01:35 +0000
Message-ID: <531392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531392
X-GitHub-Login: kayskayskays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `cocoa-archive`, a small Rust library and command-line interface for generating `NSKeyedArchiver`-compatible archives for selected macOS Cocoa objects.

I'm the upstream author, and I'd like to maintain the package in nixpkgs as well. It's generally useful for configuring macOS applications that require plist data encoded in this Cocoa-specific format.

A concrete use case is one that I have familiarity with - this package can be used to enhance Home Manager's `macos-terminal` module, which I also authored. The macOS Terminal.app application stores configuration for terminal profiles in a plist file, and certain parameters such as color and font are encoded as Cocoa archives. This package may come in handy for allowing the configuration of these extra parameters, for this module and for other similar modules.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/531392
base-commit: 0e4cf8ed43fcc223570d960cbd7806bbc251303c
