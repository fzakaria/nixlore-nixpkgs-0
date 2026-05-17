From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/blueman: Add option to enable Blueman tray applet"
Date: Sun, 17 May 2026 16:07:31 +0000
Message-ID: <521288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521288
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#475107, the blueman package contains XDG autostart files, so this wrong PR is meaningless.

Closes https://github.com/NixOS/nixpkgs/issues/514705
Closes https://github.com/NixOS/nixpkgs/pull/516323

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521288
base-commit: a0cf521e3344478c43918f5fe5904f4c5baacf54
