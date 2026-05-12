From: "vomba" <vomba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] terax: init at 0.6.1
Date: Tue, 12 May 2026 13:33:06 +0000
Message-ID: <519426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519426
X-GitHub-Login: vomba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add the [Terax](https://github.com/crynta/terax-ai) package — an open-source AI-native terminal emulator built with Tauri 2, Rust, and pnpm.

### Package details

- **Name:** terax
- **Version:** 0.6.1
- **License:** Apache 2.0
- **Platforms:** linux, darwin
- **By-name path:** pkgs/by-name/te/terax/package.nix

### Build

Built using the standard Tauri 2 nixpkgs pattern:
- `cargo-tauri.hook` for the Tauri build pipeline
- `pnpm_9` + `fetchPnpmDeps` + `pnpmConfigHook` for frontend dependencies
- `wrapGAppsHook4` for Linux desktop integration

The package builds successfully on `x86_64-linux".

### Checklist

- [x] Package builds on `x86_64-linux` (tested)
- [x] `pkgs/by-name` convention followed
- [x] Maintainer entry added
- [x] `meta.mainProgram` set to `terax`
- [x] `passthru.updateScript` configured

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519426
base-commit: fff01864e6ad190854821934b9d453075c280a2c
