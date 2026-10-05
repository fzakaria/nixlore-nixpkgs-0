From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/nix: move nix.nixPath into nix.settings.nix-path"
Date: Mon, 05 Oct 2026 11:41:28 +0000
Message-ID: <570480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570480
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#336545 because it had broken APIs that used by more than one Nix implementation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570480
base-commit: d58dbed454c50e5ced73c5ff00dbb1a92c198142
