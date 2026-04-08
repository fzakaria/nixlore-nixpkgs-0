From: "puneetmatharu" <puneetmatharu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cmakefmt: init at 0.3.0
Date: Wed, 08 Apr 2026 16:36:21 +0000
Message-ID: <507994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507994
X-GitHub-Login: puneetmatharu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [cmakefmt](https://cmakefmt.dev), a fast, correct, configurable CMake formatter written in Rust. It is a native-binary drop-in replacement for cmake-format with full legacy config conversion support.

- Homepage: https://cmakefmt.dev
- Source: https://github.com/cmakefmt/cmakefmt
- License: MIT OR Apache-2.0

The package uses pre-built binaries for four platforms:
- `x86_64-linux` (musl, static)
- `aarch64-linux` (glibc)
- `x86_64-darwin`
- `aarch64-darwin`

## Things done

- [x] Built on platform(s)
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Correct `meta.maintainers` set (added in separate commit)
- [x] `meta.sourceProvenance` set to `binaryNativeCode`
- [x] `meta.license` matches upstream (`MIT OR Apache-2.0`)
- [x] Package placed in `pkgs/by-name/cm/cmakefmt/package.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/507994
base-commit: f5576381268d3aa93a4dbabf9bbd7b83c3151ac6
