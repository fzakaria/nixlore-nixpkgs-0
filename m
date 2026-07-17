From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] sqlitebiter: init at 0.36.3
Date: Fri, 17 Jul 2026 10:48:31 +0000
Message-ID: <542909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542909
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

**sqlitebiter**: CLI tool to convert various data formats (CSV, Excel, JSON, Markdown, etc.) to SQLite database files.

Also introduces its 6 Python dependency packages: `msgfy`, `retryrequests`, `appconfigpy`, `envinfopy`, `excelrd`, and `pytablereader`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at passthru.tests.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

**AI disclosure**: This PR was produced with the assistance of `opencode` powered by `opencode/deepseek-v4-flash-free`. Every commit includes the required `Assisted-by:` trailer. All changes were manually reviewed and verified before submission.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542909
base-commit: 5c9dc8c068e6147e979aba2b246da0286ac37e25
