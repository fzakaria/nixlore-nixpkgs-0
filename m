From: "evanlhatch" <evanlhatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openspec: init at 1.1.1
Date: Tue, 17 Feb 2026 23:48:42 +0000
Message-ID: <491554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491554
X-GitHub-Login: evanlhatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description of changes

This PR adds `openspec`, an AI-native system for spec-driven development.

## About

OpenSpec is a popular framework (24.4k+ stars) that helps teams and individuals work with AI coding assistants more effectively by adding a lightweight spec layer. It ensures requirements are clear before code is written.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested using sandboxing
- [x] Tested basic functionality
- [x] Fits CONTRIBUTING.md
- [x] Package name follows naming conventions
- [x] Added myself as maintainer
- [x] Formatted with `nix fmt`

## Package Information

- **Version**: 1.1.1
- **License**: MIT
- **Platform**: All
- **Type**: Node.js + pnpm
- **Homepage**: https://github.com/Fission-AI/OpenSpec
- **Popularity**: 24.4k+ GitHub stars

## Build verification

```bash
$ nix-build -A openspec
/nix/store/...-openspec-1.1.1

$ ./result/bin/openspec --version
# Works as expected
```

## Additional notes

- Very popular project (24.4k+ stars)
- Works with 20+ AI coding assistants
- Supports spec-driven development workflow

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491554
base-commit: 4648a9ff341acaa6cca58a3547b29574543a76d7
