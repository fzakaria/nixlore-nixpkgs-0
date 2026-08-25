From: "danielo515" <danielo515@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swipeaerospace: 0.3.1 -> 0.3.3
Date: Tue, 25 Aug 2026 15:25:43 +0000
Message-ID: <556434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556434
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Bumps `swipeaerospace` from 0.3.1 to 0.3.3.

0.3.1 predates upstream's compatibility fix for AeroSpace's 0.21
socket protocol ([MediosZ/SwipeAeroSpace@38c9a4d](https://github.com/MediosZ/SwipeAeroSpace/commit/38c9a4d), released in 0.3.2). On
current AeroSpace releases (e.g. 0.21.3-Beta), the swipe gesture is
detected by the app but the workspace-switch command silently fails
against the server, so the addon appears to do nothing.

Changes between the two versions: https://github.com/MediosZ/SwipeAeroSpace/compare/v0.3.1...v0.3.3

Verified the existing `settings-window.patch` still applies cleanly to v0.3.3, and built successfully with `nix build` (aarch64-darwin) using the updated hash.

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
  - [ ] aarch64-linux
  - [ ] x86_64-linux
- [x] Tested, as applicable:
  - Package builds successfully and the resulting app now correctly switches AeroSpace workspaces on trackpad swipe (previously silently failed)
- [x] Checked that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556434
base-commit: 13eb6f872ff214b4c3303651dc658455d68f4bac
