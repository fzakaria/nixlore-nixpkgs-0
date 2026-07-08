From: "torstenboettjer" <torstenboettjer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rescile-ce: init at 0.1.185
Date: Wed, 08 Jul 2026 16:31:13 +0000
Message-ID: <539662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539662
X-GitHub-Login: torstenboettjer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
This PR introduces `rescile-ce` (Rescile Community Edition) at version `0.1.185`. It is a unified configuration server engineered for hybrid cloud automation.

As the upstream build system for this tool is not fully open-sourced yet, this package securely targets the official pre-compiled release binaries. It handles cross-platform targeting for:
- `x86_64-linux` (properly patched with an ELF interpreter and rpath settings via `patchelf`)
- `aarch64-darwin` (macOS Apple Silicon)

The package structure follows the modern RFC 140 standard inside `pkgs/by-name/`.

### Checklist
- [x] Tested using sandbox layout (`nix-build -A rescile-ce`)
- [x] Verified structure with the `by-name` placement script
- [x] Valid metadata fields provided (`description`, `homepage`, `license`, `platforms`)
- [x] Commit message matches formatting rules (`rescile-ce: init at 0.1.185`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539662
base-commit: 04c920d6a13df45afd600774c7fe9a4618c1d50e
