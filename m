From: "66HEX" <66HEX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] frame-media-converter: init at 0.31.1
Date: Sun, 12 Jul 2026 17:31:18 +0000
Message-ID: <541119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541119
X-GitHub-Login: 66HEX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Frame 0.31.1 as `frame-media-converter`.

Frame is a native desktop interface for FFmpeg media conversion. The nixpkgs attribute is `frame-media-converter` because `frame` is already taken, while the installed binary remains `frame`.

Homepage: https://github.com/66HEX/frame
Release: https://github.com/66HEX/frame/releases/tag/0.31.1
Changelog: https://github.com/66HEX/frame/releases/tag/0.31.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Additional validation performed:

- `nix-build -A frame-media-converter` succeeded on `x86_64-linux`.
- Cross/system build validation for `aarch64-linux` succeeded in CI.
- Rust package check phase passed: `672 passed; 0 failed; 6 ignored`.
- `nix-build lib/tests/maintainers.nix` succeeded.
- `nixfmt-rfc-style` succeeded.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/541119
base-commit: 18f3585b33724ff59e2d9723aa4d88fc765cab49
