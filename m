From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "top-level/release.nix: use named constituents in aggregates"
Date: Tue, 25 Aug 2026 16:53:10 +0000
Message-ID: <556456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556456
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#555622

Let's not block an eval right now.  We can retry later.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/556456
base-commit: 3c1f3f50cb8f81ed08652241f379f856c7aa592b
