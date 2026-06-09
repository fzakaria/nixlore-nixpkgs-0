From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sif: 0-unstable-2026-04-24 -> 0-unstable-2026-06-09
Date: Tue, 09 Jun 2026 22:24:58 +0000
Message-ID: <530117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530117
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `sif` to the latest default-branch commit (`0-unstable-2026-06-09`). The r-ryantm auto-update has been lagging (last bump 2026-05-03), so this is a manual bump, I maintain this package.

rev + `hash` + `vendorHash` were refreshed with `nix-update`.

###### Things done

- Built the package locally (`nix-build -A sif`) and ran the resulting binary
- `doCheck` stays off — the test suite needs network (httptest)
- Tested via `nix-update sif --version=branch`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530117
base-commit: 68faecd3a750d12ac51322c0ac3d1c12e519efaa
