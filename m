From: "aspauldingcode" <aspauldingcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] instantview: init at 2.24.8.0
Date: Tue, 21 Jul 2026 18:47:29 +0000
Message-ID: <544307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544307
X-GitHub-Login: aspauldingcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- Add `instantview` (Silicon Motion SM76x Linux userspace + firmware) under `pkgs/os-specific/linux/`
- Add `hardware.instantview.enable` NixOS module (EVDI, udev, systemd)

## Test plan
- [x] `NIXPKGS_ALLOW_UNFREE=1 nix-build -A instantview` (`x86_64-linux`)
- [x] `./pkgs/os-specific/linux/instantview/update.sh` (already current)
- [x] NixOS: `hardware.instantview.enable = true` on local host

---
GitHub: https://github.com/NixOS/nixpkgs/pull/544307
base-commit: 8c6175f1d9ffb15fb1f5b8db0ba0ecfb78983f0f
