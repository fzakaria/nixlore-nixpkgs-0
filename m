From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kasane: init at 0.3.0
Date: Sun, 29 Mar 2026 00:14:56 +0000
Message-ID: <504545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504545
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [Kasane](https://github.com/Yus314/kasane), an alternative frontend for the [Kakoune](https://kakoune.org/) text editor written in Rust. It communicates with Kakoune via `kak -ui json` and provides both a TUI (crossterm) and an optional GPU (wgpu) backend.

### Features

- TUI backend using crossterm
- Optional GPU backend via `withGui` parameter (wgpu + glyphon)
- WASM plugin system (wasmtime Component Model)
- Declarative UI architecture (Element tree + TEA)

### Things done

- [x] Built locally with `nix-build`
- [x] Tested with `nix-build -A kasane.tests.version`
- [x] All 1118 cargo tests pass
- [x] Verified both TUI and GUI variants build correctly
- [x] Formatted with `nixfmt`
- [x] Added maintainer entry (`yus314`)
- [x] Uses `finalAttrs` pattern
- [x] Includes `passthru.updateScript` for `nix-update`

### Commits

1. `maintainers: add yus314` — adds maintainer entry to maintainer-list.nix
2. `kasane: init at 0.3.0` — adds the package expression

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504545
base-commit: 4506ce2bfe49166e37f8ce59ee5494763ac05de7
