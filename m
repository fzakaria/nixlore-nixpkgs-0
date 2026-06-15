From: "jamesarch" <jamesarch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] createrepo-rs: init at 0.1.9
Date: Mon, 15 Jun 2026 11:15:23 +0000
Message-ID: <531948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531948
X-GitHub-Login: jamesarch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `createrepo-rs`, a pure Rust implementation of `createrepo_c` for generating RPM repository metadata. Compatible with `dnf`/`yum`.

- Zero FFI, no C library dependencies
- Parallel metadata generation
- Supports gzip, zstd, bzip2, xz compression

## Checklist

- [x] package builds: `nix build .#createrepo-rs` (tested in Docker container, aarch64-linux)
- [x] `meta.description` does not start with article
- [x] `meta.license` accurately matches source
- [x] `meta.mainProgram` set
- [x] added myself to `maintainers/maintainer-list.nix`
- [ ] NixOS module (not applicable — CLI tool)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531948
base-commit: 82ded76adfdf081fa3aebffc7634f2a95c4a367c
