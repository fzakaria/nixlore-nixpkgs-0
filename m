From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.29.0 -> 2.30.0
Date: Wed, 19 Aug 2026 00:08:50 +0000
Message-ID: <554122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554122
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zennotes-desktop 2.29.0 -> 2.30.0. I'm the upstream author of ZenNotes.

2.30.0 is the Atlas release: the whole vault drawn as a stable, deterministic map of notes and links (2D and 3D, fully keyboard-driven, themeable), alongside a cross-view Tasks filter and a sweep of eight fixes and small features (rebindable new-note shortcut, live-preview and markdown-link rendering fixes, workflows on remote vaults, counts for buffer motions, a math size slider). Nothing changes in how the package builds or is wrapped; the bump is version plus the two hashes.

Hash provenance: `npmDepsHash` and the `src` hash are the values our repo's own Nix packaging CI computed and build-verified on a Nix runner for this release (the in-repo flake builds the same workspace from the same lockfile, and that build passed on v2.30.0): https://github.com/ZenNotes/zennotes/actions/runs/32199717262

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.30.0

## Things done

- Built on platform(s)
  - [x] x86_64-linux (equivalent derivation with these hashes build-verified
        in upstream repo CI on x86_64-linux)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554122
base-commit: e44a052fd90ae66df38a543ea4dd9fda03be7714
