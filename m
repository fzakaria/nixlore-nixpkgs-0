From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: rewrite import unit references in one pass
Date: Thu, 19 Nov 2026 20:56:08 +0000
Message-ID: <590595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590595
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrite zfs-import-cache.service references in a single pass. Avoid warnings for units without a matching reference.

Rebuilt OpenZFS on x86_64-linux. All 16 installed units and symlinks are unchanged after store path normalization.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590595
base-commit: 8d9e69e3a88ed9828c75bc6265b7dc67a6c800c7
