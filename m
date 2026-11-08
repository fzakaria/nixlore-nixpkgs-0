From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] blint: 3.0.5 -> 4.0.1; python3Packages.{multi-demangle, wasm-tools}: init
Date: Sun, 08 Nov 2026 11:30:09 +0000
Message-ID: <584909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584909
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes

> [!IMPORTANT]
> This update is breaking, so wait for branch-off before merging (https://github.com/NixOS/nixpkgs/issues/567567).

- python3Packages.multi-demangle: init at 2.1.1
  - Description: `Demangling support for various languages and compilers`
  - [Homepage](https://github.com/AppThreat/multi-demangle)
- python3Packages.wasm-tools: init at 2.1.0
  - Description: `WebAssembly parser and disassembler in python`
  - [Homepage](https://github.com/appthreat/wasm-tools)
- blint: 3.0.5 -> 4.0.1
  - Changelog: https://github.com/owasp-dep-scan/blint/releases/tag/v4.0.1
  - Diff: https://github.com/owasp-dep-scan/blint/compare/v3.0.5...v4.0.1

Assisted-By: nix-init
Closes: https://github.com/NixOS/nixpkgs/issues/472201

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584909
base-commit: b99a8f8198a14320c8d36071ec8933ec36afe140
