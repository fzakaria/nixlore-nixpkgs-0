From: "ShevRuslan1" <ShevRuslan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refract: init at 1.3.4
Date: Wed, 19 Aug 2026 20:18:50 +0000
Message-ID: <554450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554450
X-GitHub-Login: ShevRuslan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

﻿## Summary

Package Refract, an open-source Minecraft launcher, from source.

## Details

- Adds a source-built Tauri/Rust package under pkgs/by-name/re/refract.
- Uses the tagged v1.3.4 source archive and fixed pnpm dependency hash.
- Includes WebKitGTK 4.1, app-indicator, runtime libraries, and Java 8/17/21/25 on the wrapped PATH.
- Disables the upstream self-updater in the immutable Nix package.

## Checks

The expression was derived from the project's existing Nix source package. Please run the current nixpkgs package evaluation and formatting checks in CI; this environment does not have Nix installed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554450
base-commit: 566b4440dbf06352ed5504a51aa9db035a0bb9dd
