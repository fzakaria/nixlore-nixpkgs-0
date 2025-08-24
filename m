From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "linuxManualConfig: reinstate Rust"
Date: Sun, 24 Aug 2025 18:35:48 +0000
Message-ID: <436543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436543
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#436245

Reason for revert: be able to build nixos-unstable with less rebuilds __now__ and re-apply the same after that (e.g. after another kernel bump).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/436543
base-commit: 41cae5beb603cdb8d05f880c1b606cf2c7e6b383
