From: "hz2" <hz2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] esp-rust-bin: init at 1.99.0.0, flipperzero-tools: init at 0.15.0
Date: Fri, 30 Oct 2026 00:15:07 +0000
Message-ID: <580741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580741
X-GitHub-Login: hz2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopen of #580047, which GitHub permanently closed after a local git mishap (a nixpkgs-review shallow-fetch artifact caused a bad amend) force-pushed a history-disjoint commit to the branch. The branch has since been restored to correct history; GitHub does not allow reopening a PR once this happens.

Adds myself (hz2) to the maintainer list, and includes the two packages I plan to maintain as separate commits in this PR:

- `maintainers: add hz2`
- `esp-rust-bin: init at 1.99.0.0`: prebuilt esp-rs Rust with Xtensa support (ESP32, ESP32-S2, ESP32-S3)
- `flipperzero-tools: init at 0.15.0`: host tools for Rust apps on the Flipper Zero

Includes the review fixes from #580047 (repo rename to flipperzero-rs, homepage/changelog URLs, esp-rust-bin license to mit-only) plus a fix for a separate aarch64-linux build failure (upstream generate-bindings.rs has no unix+aarch64 TOOLCHAIN branch).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Tests in [lib/tests] or [pkgs/test] for functions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580741
base-commit: 30774fe337bfce5bf7314c8e0e4ea27cca7c82f3
