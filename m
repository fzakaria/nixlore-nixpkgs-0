From: "wykurz" <wykurz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rcp: 0.40.0 -> 0.42.0
Date: Fri, 13 Nov 2026 03:44:27 +0000
Message-ID: <587494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587494
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update rcp from 0.40.0 to 0.42.0 and refresh the source and Cargo dependency hashes.

[Changelog](https://github.com/wykurz/rcp/blob/v0.42.0/CHANGELOG.md). Remote transfers require matching `rcp`/`rcpd` versions; 0.41.0 advanced the remote compatibility revision to 11.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), and [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md).
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] `nix-build -A rcp --no-out-link` passed, including upstream tests: 1,973 passed, 0 failed, 165 ignored.
- [x] Built `rcp --version` reports `rcp 0.42.0`.
- [x] `nixfmt --check` and `git diff --check` passed.

AI assistance: Codex (GPT-6) prepared the package update and this PR description. Verification used the Nix build, upstream test suite, nixfmt, and Git whitespace checks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587494
base-commit: 2da909935c71fbb84730949649588758d042d52d
