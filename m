From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Reapply "nixos/nixpkgs.config: make use of the module defined in config.nix""
Date: Sun, 10 May 2026 18:28:13 +0000
Message-ID: <518791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518791
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#517762

Breaks eval of the nixpkgs.metrics job and blocks nixos-unsable.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518791
base-commit: 539206eac557c86e4b6134dc65d2bb63482b7940
