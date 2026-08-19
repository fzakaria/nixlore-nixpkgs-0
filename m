From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.30.0 -> 2.31.0
Date: Wed, 19 Aug 2026 23:16:23 +0000
Message-ID: <554514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554514
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zennotes-desktop 2.30.0 -> 2.31.0. I'm the upstream author of ZenNotes.

2.31.0 makes ZenNotes Cloud stream large files (over 5 MB) directly from disk to object storage instead of inlining them into the sync request, and ships a four-fix community sweep (title-first buffer switcher, vim jump history through the Tasks and Tags views, an nvm-aware Raycast toolchain check on macOS, and a which-key card that fits short tiled-WM windows). Nothing changes in how the package builds or is wrapped; the bump is version plus the two hashes.

Hash provenance: `npmDepsHash` and the `src` hash are the values our repo's own Nix packaging CI computed and build-verified on a Nix runner for this release (the in-repo flake builds the same workspace from the same lockfile, and that build passed on v2.31.0): https://github.com/ZenNotes/zennotes/actions/runs/32312172084

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.31.0

## Things done

- Built on platform(s)
  - [x] x86_64-linux (equivalent derivation with these hashes build-verified
        in upstream repo CI on x86_64-linux)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554514
base-commit: 9ce819164bd10deb4ec019b8534c19316bd5b44f
