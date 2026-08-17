From: "mveril" <mveril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pyscf: support aarch64-linux
Date: Mon, 17 Aug 2026 16:17:24 +0000
Message-ID: <553667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553667
X-GitHub-Login: mveril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable PySCF on `aarch64-linux`. The package evaluates successfully for the platform and a preliminary import and quick run was verified under aarch64 QEMU. A full native build is left to the standard Nixpkgs CI builders.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux (with qemu)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553667
base-commit: 520ce3f46a36165a9a6c60a35d038832e693e4c1
