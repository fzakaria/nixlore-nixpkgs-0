From: "fcosanabria" <fcosanabria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tine: init at 0.6.2
Date: Tue, 21 Jul 2026 06:00:51 +0000
Message-ID: <544077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544077
X-GitHub-Login: fcosanabria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description of the package: Tine is a fast, local, Logseq-compatible outliner built with Tauri 2 + SolidJS.

Homepage: https://github.com/martinkoutecky/tine

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Notes

- Uses `--no-bundle` via `tauriBuildFlags` because upstream has signing configured (public key in `tauri.conf.json`) but we don't need to sign bundles for nixpkgs. The binary is copied directly to `$out/bin/`.
- All 106 upstream unit tests pass during `checkPhase`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544077
base-commit: 6e90d09d59dde7442b03cde4a2682b415f78848c
