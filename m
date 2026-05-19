From: "DArtagan" <DArtagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qbz: 1.2.10 -> 1.2.13
Date: Tue, 19 May 2026 20:03:18 +0000
Message-ID: <522040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522040
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update qbz from 1.2.10 to 1.2.13.

Changelog: https://github.com/vicrodh/qbz/releases/tag/v1.2.13

Notable changes since 1.2.10:
- Linux graphics auto-config helper and boot watchdog for risky GPU settings
- Full queue session restore across launches
- Chromecast playback fix (connected but never played)
- macOS shared mode audio fixes and title bar rework
- Dependency bumps (Tauri 2.11, tokio, vite 8)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522040
base-commit: 507b9f4d072bab5c89de83d2eb07fd8e98ba6192
