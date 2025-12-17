From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "ed: 1.22.2 -> 1.22.3"
Date: Wed, 17 Dec 2025 22:09:22 +0000
Message-ID: <471823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471823
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#466552

This breaks darwin stdenv, see https://github.com/NixOS/nixpkgs/pull/466552#issuecomment-3664119639.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471823
base-commit: 316d7bfa215e60b52d55ea106b2cd274a14d321b
