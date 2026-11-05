From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uarray: fix license
Date: Thu, 05 Nov 2026 10:29:41 +0000
Message-ID: <583560.patch.ada0b5f3952a@nixpkgs.nixlore.dev>
In-Reply-To: <583560@nixpkgs.nixlore.dev>
References: <583560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583560/commits/ada0b5f3952a9463a335aa5dfa4bef7c50794fb5
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/uarray/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
index 3afa6bda55a0..c8aa63a0eeed 100644
--- a/pkgs/development/python-modules/uarray/default.nix
+++ b/pkgs/development/python-modules/uarray/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     description = "Universal array library";
     homepage = "https://github.com/Quansight-Labs/uarray";
     changelog = "https://github.com/Quansight-Labs/uarray/releases/tag/${src.tag}";
-    license = lib.licenses.bsd0;
+    license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.pbsds ];
   };
 }
