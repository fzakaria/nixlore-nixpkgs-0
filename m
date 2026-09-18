From: "zackmsa777-a11y" <zackmsa777-a11y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustftechh: init at 0.1.0
Date: Fri, 18 Sep 2026 12:55:48 +0000
Message-ID: <564581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564581
X-GitHub-Login: zackmsa777-a11y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add **rustftechh**, a system information fetch tool written in Rust.

- **crates.io**: [`rustftechh`](https://crates.io/crates/rustftechh) v0.1.0
- **Binary / mainProgram**: `rustfetch`
- **Homepage**: https://github.com/zackmsa777-a11y/rustfetch
- Built with `fetchCrate` from crates.io

### Naming note

The attribute / directory is `rustftechh` (crates.io crate name) because **`rustfetch` is already taken** in nixpkgs by a different project ([`lemuray/rustfetch`](https://github.com/lemuray/rustfetch)). The installed binary remains `rustfetch` via `meta.mainProgram`.

## Checklist

- [x] package builds successfully (`nix-build` / `callPackage` against nixpkgs; hashes verified)
- [x] `meta.mainProgram` set
- [x] `meta.license` (MIT + Apache-2.0)
- [x] `meta.platforms = lib.platforms.unix`
- [x] maintainer entry added (`zackmsa777-a11y`)
- [x] tested binary runs (`rustfetch --help`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564581
base-commit: b95fc8a18fe27d39389c28dee407fbac8952ec98
