From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Revert "nixos/nginx: return nginx config formatter""
Date: Thu, 28 May 2026 22:59:06 +0000
Message-ID: <525379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525379
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#525375

This should work after #498423 which adds the max-empty-lines flag.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525379
base-commit: 82681afcea6ff6af8d56a2d108f75a03e9e1eee4
