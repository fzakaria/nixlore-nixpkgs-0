From: "simonswine" <simonswine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] grafana-alloy: 1.11.3 -> 1.12.2
Date: Thu, 08 Jan 2026 00:08:46 +0000
Message-ID: <477910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477910
X-GitHub-Login: simonswine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The automated nix-update is broken as Grafana Alloy's frontend switched from yarn lock files to npm lock files.

This works well for me, but I am not able to test the nix-update passthru works as intended.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/477910
base-commit: 527b1d16b438b51fbc744581592fe885c90a4838
