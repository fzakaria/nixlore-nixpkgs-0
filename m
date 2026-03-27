From: "0-don" <0-don@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clippy-clipboard: init at 1.5.8
Date: Fri, 27 Mar 2026 22:38:17 +0000
Message-ID: <504239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504239
X-GitHub-Login: 0-don
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add clippy-clipboard, a clipboard manager built with Rust and TypeScript using Tauri.

- Project homepage: https://github.com/0-don/clippy
- Version: 1.5.8
- License: MIT
- Platform: x86_64-linux (binary .deb repackage)

## Things done

- [x] Built on Linux
- [x] Tested `nix-build`
- [x] Added maintainer entry to `maintainers/maintainer-list.nix`
- [x] Package uses `by-name` convention (`pkgs/by-name/cl/clippy-clipboard/package.nix`)
- [x] `meta.sourceProvenance` includes `binaryNativeCode`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504239
base-commit: 878d8fd55c89e638fe0560f8b76f7f8da65bb286
