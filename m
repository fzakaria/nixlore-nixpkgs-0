From: "DmitrySkibitsky" <DmitrySkibitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fastpotify: init at 0.6.0
Date: Thu, 03 Sep 2026 08:21:36 +0000
Message-ID: <559428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559428
X-GitHub-Login: DmitrySkibitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

- Adds `fastpotify`, a fast native Spotify client with local playback and Spotify Connect, built with `librespot` and `egui`.
- Upstream: https://github.com/crmne/fastpotify
- License: MIT

## Test plan

- [x] Built on `x86_64-linux`
- [x] `cargo test` suite passes (256 tests) during `checkPhase`
- [x] Ran the resulting binary (`fastpotify --version`)
- [x] Formatted with `nixfmt`
- [x] Package follows `pkgs/by-name` conventions (single `package.nix`, attribute name matches directory)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559428
base-commit: 5c1c3f84e8470471d01ca62a7c2507db6665a5af
