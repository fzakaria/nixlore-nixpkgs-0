From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.dissect-cstruct: update license
Date: Thu, 22 Jan 2026 11:24:04 +0000
Message-ID: <482648.patch.786e3e89ada2@nixpkgs.nixlore.dev>
In-Reply-To: <482648@nixpkgs.nixlore.dev>
References: <482648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482648/commits/786e3e89ada20566f9ac8ede7eee2e98e440a4b6
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With dissect.cstruct release 3.4 the license changed to Apache 2.0.

https://github.com/fox-it/dissect.cstruct/releases/tag/3.4
---
 pkgs/development/python-modules/dissect-cstruct/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dissect-cstruct/default.nix b/pkgs/development/python-modules/dissect-cstruct/default.nix
index 3d379304fac0..955dfd829c71 100644
--- a/pkgs/development/python-modules/dissect-cstruct/default.nix
+++ b/pkgs/development/python-modules/dissect-cstruct/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     description = "Dissect module implementing a parser for C-like structures";
     homepage = "https://github.com/fox-it/dissect.cstruct";
     changelog = "https://github.com/fox-it/dissect.cstruct/releases/tag/${src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
 }
