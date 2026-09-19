From: "0xdeafbeef" <0xdeafbeef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steve: init at 1.5.2
Date: Sat, 19 Sep 2026 15:21:59 +0000
Message-ID: <564960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564960
X-GitHub-Login: 0xdeafbeef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Additional validation:
- Cross-compiled from x86_64-linux to aarch64-linux.
- All upstream server tests passed with CUSE in a NixOS VM.
- `lib/tests/maintainers.nix`, nixfmt and nixpkgs-vet passed.
- Tested with make, ninja and cargo as clients.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564960
base-commit: 4f42284700478407c81293d7bc3a38f8f49102e5
