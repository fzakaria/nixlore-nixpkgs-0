From: "roehrijn" <roehrijn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warp-terminal: 0.2026.04.15.08.45.stable_04 -> 0.2026.04.29.08.57.stable_01
Date: Wed, 06 May 2026 06:25:00 +0000
Message-ID: <517148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517148
X-GitHub-Login: roehrijn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Warp went open-source on 2026-04-28 (https://www.warp.dev/blog/warp-is-now-open-source). The core client is now AGPLv3, the UI framework crates (`warpui_core`/`warpui`) are MIT. Updated license accordingly.

#### Tested using sandboxing
- [x] Built on: `x86_64-linux`

#### Built on platform(s)
- [x] `x86_64-linux`
- [ ] `aarch64-linux` (covered by ofborg)
- [ ] `x86_64-darwin` / `aarch64-darwin` (covered by ofborg)

#### Tested execution of all binary files (usually in `./result/bin/`)
- [x] `./result/bin/warp-terminal` launches without errors

#### Meets Nixpkgs contribution standards
- [x] Yes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517148
base-commit: 8c2cf2f4f16e33a2704def0f466e443349c1c6a4
