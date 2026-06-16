From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/xdg/autostart: actually disable generation of autostart units"
Date: Tue, 16 Jun 2026 03:47:51 +0000
Message-ID: <532178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532178
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#530372

There's no reason to add a new option. If `enable = false` isn't functioning, just fix that. I think removing the line at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L190 will resolve the issue.

cc @Atemu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532178
base-commit: 567a49d1913ce81ac6e9582e3553dd90a955875f
