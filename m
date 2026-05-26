From: "yisraeldov" <yisraeldov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tiny-wii-backup-manager: init at 6.0.4
Date: Tue, 26 May 2026 09:48:48 +0000
Message-ID: <524391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524391
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
- For non-Linux: Is sandboxing enabled in nix.conf?
  - [ ] macOS
  - [ ] N/A
- [x] Tested, as applicable:
  - [x] `nix-build -A tiny-wii-backup-manager`
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.
  - Not run; new leaf package.
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - Verified `./result/bin/TinyWiiBackupManager` is executable.
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - New package.
- [x] Ensured that relevant documentation is up to date
- [x] Fits `CONTRIBUTING.md`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/524391
base-commit: d17c41910d0d0cef8cc7ee4bc0d8067ee2c0ccb0
