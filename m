From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sif: 0-unstable-2026-06-09 -> 0-unstable-2026-06-11
Date: Thu, 11 Jun 2026 02:41:29 +0000
Message-ID: <530572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530572
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

bumps sif to the latest commit on main. r-ryantm's been lagging so i'm doing it by hand, i maintain this package.

rev + hash + vendorHash refreshed with nix-update.

###### things done

- built it locally (`nix-build -A sif`) and ran the binary
- doCheck stays off, the test suite needs network

---
GitHub: https://github.com/NixOS/nixpkgs/pull/530572
base-commit: e4ade1db48ff481708436f206a377be351a38974
