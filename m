From: "rapatao" <rapatao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] md2: init at 0.3.0
Date: Mon, 29 Jun 2026 20:34:05 +0000
Message-ID: <536794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536794
X-GitHub-Login: rapatao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `md2`, a CLI tool to convert Markdown files to PDF, HTML, and text.

- Upstream: https://github.com/rapatao/md2
- Version: 0.3.0
- License: MIT
- Packaged with `buildGoModule` under `pkgs/by-name/`.
- Pure Go, no platform-specific dependencies — runs on all platforms (no `meta.platforms` restriction).

Adding myself (`rapatao`) as maintainer; I am the upstream author and use it daily on macOS.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] `nix-build -A md2` succeeds (tests run via `doCheck`, all pass)
- [x] Formatted with `nixfmt-rfc-style`
- [x] Tested execution of binary: `result/bin/md2 -version`
- [x] Fits the [meta guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/536794
base-commit: 148714cc7d5e7f5e8ac9a20deb7c9c5da54e009f
