From: "sadjow" <sadjow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prek: 0.3.8 -> 0.3.9
Date: Tue, 14 Apr 2026 01:52:51 +0000
Message-ID: <509787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509787
X-GitHub-Login: sadjow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested via one or more NixOS test(s) if existing tests cover the changes
- [ ] Tested compilation of all pkgs that depend on this change using `nixpkgs-review` rev-by-commit
- [x] Tested execution of the binary with `nix build .#prek --no-link`
- [ ] Added or updated tests if this change requires them

## Notes

`prek` 0.3.9 was released on 2026-04-13 and includes the upstream fix to honor repo- and worktree-scoped `core.hooksPath`:

- j178/prek#1892
- release notes: https://github.com/j178/prek/releases/tag/v0.3.9

That fix is useful for downstream consumers like `devenv`, which currently need a wrapper around older `prek` behavior until nixpkgs picks up this release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509787
base-commit: 4ed2dff2b5c2970997ed3a12aae50181a352f719
