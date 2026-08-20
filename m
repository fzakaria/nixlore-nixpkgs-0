From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zennotes-desktop: 2.31.0 -> 2.34.0
Date: Thu, 20 Aug 2026 16:54:19 +0000
Message-ID: <554739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554739
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zennotes-desktop 2.31.0 -> 2.34.0 (three upstream releases, 2.32.0, 2.33.0 and 2.34.0, one commit each). I am the upstream author of ZenNotes.

2.32.0 makes wrapped Vim motions configurable between display-row and logical-line behavior, adds Ctrl+D selective cleanup to Open Buffers, and fixes server-backed custom task statuses reverting after watcher rescans or refreshes. Nothing changes in how the package builds or is wrapped; this is the version plus the two fixed-output hashes.

Hash provenance: npmDepsHash and the source hash were computed by the upstream Nix packaging workflow on a real Nix runner, then verified by building both upstream Nix packages: https://github.com/ZenNotes/zennotes/actions/runs/32394157960

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.32.0

2.33.0 followed the same day: ZenNotes Cloud sync now reports an incomplete sync honestly (a capacity rejection shows the real limit and a Review action instead of a green status), unlinking a device and deleting a cloud vault are separate confirmed actions, and the usage card counts synced files by kind. Again nothing changes in how the package builds or is wrapped; the second commit is version plus the two hashes.

Hash provenance for 2.33.0: same pipeline, build-verified on a Nix runner in the upstream repo for v2.33.0: https://github.com/ZenNotes/zennotes/actions/runs/32404647138

Changelog 2.33.0: https://github.com/ZenNotes/zennotes/releases/tag/v2.33.0

2.34.0 fixes two `zn open` (CLI) behaviors: opening a folder from the terminal after closing every window no longer brings the previous vault window back, and Move to Trash inside a temporary folder session sends the note to the system Trash with a visible toast instead of silently doing nothing. Again nothing changes in how the package builds or is wrapped; the third commit is version plus the two hashes.

Hash provenance for 2.34.0: same pipeline, build-verified on a Nix runner in the upstream repo for v2.34.0: https://github.com/ZenNotes/zennotes/actions/runs/32420632932

Changelog 2.34.0: https://github.com/ZenNotes/zennotes/releases/tag/v2.34.0

## Things done

- Built on platform(s)
  - [x] x86_64-linux (the same source and dependency hashes were build-verified in upstream Nix CI)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554739
base-commit: f6e08660f7b48c59885a6961cd22dbea93c3261f
