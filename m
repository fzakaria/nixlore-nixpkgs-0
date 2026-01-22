From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dissect-database: update license
Date: Thu, 22 Jan 2026 11:24:06 +0000
Message-ID: <482648.patch.b0ea48f77675@nixpkgs.nixlore.dev>
In-Reply-To: <482648@nixpkgs.nixlore.dev>
References: <482648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482648/commits/b0ea48f776756356222c7ac4df49e6b495b5b3d0
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With dissect.database release 1.0 the license changed to Apache 2.0.

https://github.com/fox-it/dissect.database/releases/tag/1.0
---
 pkgs/development/python-modules/dissect-database/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dissect-database/default.nix b/pkgs/development/python-modules/dissect-database/default.nix
index 6fb61380bfc7..3113cd4cdbc7 100644
--- a/pkgs/development/python-modules/dissect-database/default.nix
+++ b/pkgs/development/python-modules/dissect-database/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     description = "Dissect module implementing a parser for various database formats";
     homepage = "https://github.com/fox-it/dissect.database";
     changelog = "https://github.com/fox-it/dissect.database/releases/tag/${src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
