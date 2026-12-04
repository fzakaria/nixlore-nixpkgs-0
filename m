From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cuda-oxide: 0.2.1 -> 0.5.0
Date: Fri, 04 Dec 2026 10:42:10 +0000
Message-ID: <597455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597455
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **cuda-oxide: 0.2.1 -> 0.5.0** ([Diff](https://github.com/NVIDIA/cuda-rust/compare/v0.2.1...cuda-oxide/v0.5.0), [Changelog](https://github.com/NVIDIA/cuda-rust/releases/tag/cuda-oxide/v0.5.0))

Upstream is now a monorepo (`cuda-oxide/` sub-workspace, tags `cuda-oxide/vX.Y.Z`), runs on stable Rust and `cargo-oxide` is CUDA-free, so the CUDA build inputs and `RUSTC_BOOTSTRAP` are dropped.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested basic functionality of all binary files (`cargo-oxide --version`)

---

This PR was prepared with AI assistance (Claude Code, claude-opus-5-5) and reviewed by me.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597455
base-commit: a09a91fbdccabc4c45e2b2452d0ba3f2ae1a16a1
