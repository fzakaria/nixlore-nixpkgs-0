From: "badheuristic" <badheuristic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] z13ctl: init at 1.1.6
Date: Thu, 07 May 2026 04:22:01 +0000
Message-ID: <517531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517531
X-GitHub-Login: badheuristic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
This PR adds `z13ctl`, a specialized utility for the 2025 ASUS ROG Flow Z13 (GZ302). It provides high-level control over hardware features that are otherwise difficult to manage on Linux for this specific model.

Features included:
- TDP power limits and custom Fan curves via `asus-wmi`.
- Keyboard and Lightbar RGB control via hidraw.
- Battery charge limits and BIOS attributes (boot sound, panel overdrive).
- CPU Curve Optimizer (undervolting) support via `ryzen_smu`.

Homepage: https://github.com/dahui/z13ctl

### Things done
- [x] Built on platform: x86_64-linux
- [x] Tested basic functionality of all binary files in `./result/bin/`
- [x] Verified hardware communication (fans/TDP/RGB) on a 2025 GZ302 device.
- [x] Follows `pkgs/by-name` structure.
- [x] Added myself (`badheuristic`) to `maintainers/maintainer-list.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517531
base-commit: 0110fe7e6f93062244c5d2f3a6414d3e7b3b3912
