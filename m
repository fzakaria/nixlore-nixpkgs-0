From: "ltpie123" <ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lazymake: init at 0.2.0
Date: Wed, 14 Jan 2026 00:48:43 +0000
Message-ID: <479887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479887
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Add `lazymake`, a modern TUI for Makefiles with interactive target selection and dependency visualization.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside nixos/tests)
  - N/A - no existing tests for this type of package
- [x] Tested compilation of all packages that depend on this change using `nixpkgs-review`
  - N/A - new package with no dependents
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - [x] `lazymake --help` works
  - [x] `lazymake` launches TUI successfully
- [x] Added package to pkgs/by-name structure
- [x] Package follows pkgs/by-name conventions
- [x] Fits CONTRIBUTING.md

## Package Details

- **Package name:** lazymake
- **Version:** 0.2.0
- **Homepage:** https://github.com/rshelekhov/lazymake
- **License:** MIT
- **Language:** Go
- **Platforms:** unix (Linux, macOS)

## Features

- Interactive TUI for browsing and running Makefile targets
- Fuzzy search for targets
- Dependency graph visualization  
- Execution history tracking
- Variable inspection
- Syntax highlighting
- Safety warnings for dangerous commands
- Performance tracking

## Testing

```bash
nix-build -A lazymake
./result/bin/lazymake --help
```

Built successfully and executes correctly.

---

**Note:** This package is also being submitted to NUR for faster availability while this PR is under review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479887
base-commit: e22e7655a899be4b86bb95f98f44aee2f62ab2e4
