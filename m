From: "visadaking" <visadaking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nuclear: 0.6.48 -> 1.56.4
Date: Sat, 28 Nov 2026 18:14:20 +0000
Message-ID: <594665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594665
X-GitHub-Login: visadaking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

- update Nuclear from `0.6.48` to `1.56.4`.
- track the new release tag format `player@<version>`.
- linux: continue using the official `Nuclear_<version>_amd64.AppImage`.
- macOS: add official `Nuclear_<version>_x64.app.tar.gz` and `Nuclear_<version>_aarch64.app.tar.gz`.
- add `sourceProvenance = [ binaryNativeCode ]`.

## Testing

- [x] `nix-build -A nuclear --no-out-link` on x86_64-linux
- [ ] macOS runtime test (I don't have a macOS machine)

/cc @NotAShelf

---
GitHub: https://github.com/NixOS/nixpkgs/pull/594665
base-commit: 057e1512245411c0c86db527977b053de8119ede
