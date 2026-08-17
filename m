From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.28.2 -> 2.29.0
Date: Mon, 17 Aug 2026 20:35:26 +0000
Message-ID: <553705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553705
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update zennotes-desktop 2.28.2 -> 2.29.0. I'm the upstream author of ZenNotes.

2.29.0 is the block-references release: `[[Note^block-id]]` links now navigate, complete, and embed the exact block (Obsidian's `[[Note#^id]]` spelling included), Typst math gains command completion, task forwarding carries a task's whole subtree, and the self-hosted server grows a workflow API. The desktop package builds from the same workspace as before; no packaging structure changed, only version and hashes.

Hash provenance: the `src` hash was computed with `nix-prefetch-url --unpack` against the `v2.29.0` tag on native `aarch64-linux`, and independently confirmed by the upstream repo's own Nix CI (its fixed-output check reports the same value). `npmDepsHash` was computed with `prefetch-npm-deps` from the tag's `package-lock.json` and matches the value the upstream packaging CI build-verified for this release.

Build verification on native `aarch64-linux`: `nix-build -A zennotes-desktop` with exactly this `package.nix` completed successfully (`/nix/store/...-zennotes-desktop-2.29.0`) and the installed `zennotes-desktop` wrapper is present and executable.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.29.0

Automation disclosure: this update was prepared with Claude Code; the hashes and the build verification above were produced by real `nix` runs as described.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553705
base-commit: ae05bea4498b2c3d7edd946892fcf9779d7bf65b
