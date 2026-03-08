From: "sudoforge" <no-reply@sudoforge.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mdformat-toc: remove broken attribute
Date: Sun, 08 Mar 2026 02:45:10 +0000
Message-ID: <497774.patch.9dd862993434@nixpkgs.nixlore.dev>
In-Reply-To: <497774@nixpkgs.nixlore.dev>
References: <497774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497774/commits/9dd862993434fae417aaae6e78c6c0d562f430f1
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was set as broken due to a test failure in an mdformat plugin [0],
which has now been fixed.

[0]: https://github.com/KyleKing/mdformat-admon/issues/25
---
 pkgs/development/python-modules/mdformat-toc/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/mdformat-toc/default.nix b/pkgs/development/python-modules/mdformat-toc/default.nix
index f1929b1191f7..1d58102fc581 100644
--- a/pkgs/development/python-modules/mdformat-toc/default.nix
+++ b/pkgs/development/python-modules/mdformat-toc/default.nix
@@ -35,6 +35,5 @@ buildPythonPackage rec {
       aldoborrero
       polarmutex
     ];
-    broken = true; # broken test due to changes in mdformat; compare https://github.com/KyleKing/mdformat-admon/issues/25
   };
 }
