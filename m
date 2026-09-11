From: "delikesance" <delikesance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] terminus: init at 0.1.0-unstable-2026-09-11
Date: Fri, 11 Sep 2026 14:47:18 +0000
Message-ID: <562315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562315
X-GitHub-Login: delikesance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add `terminus`, an open-source Termius alternative (SSH/SFTP desktop client built with Rust + Tauri), for Linux.

- Homepage: https://github.com/delikesance/terminus
- Shared in-tree derivation also lives in the upstream repo as `nix/package.nix`
- Binary cache / flake: FlakeHub `delikesance/terminus` and Cachix `delikesance-terminus` (published from upstream release CI)

## Things done

- Built on platform(s)
  - [ ] x86_64-linux (local eval of pname/version/meta only so far; full Tauri build is heavy — ofborg welcome)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested via one or more NixOS test(s) if applicable (no module)
- [ ] Tested compilation of all pkgs that depend on this change (N/A)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)


Made with [Cursor](https://cursor.com)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562315
base-commit: ebc4aff2d55dcf4c3c7190cadb00960ed9ad85cf
