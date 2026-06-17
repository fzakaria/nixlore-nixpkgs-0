From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.laszip: fix pname
Date: Wed, 17 Jun 2026 20:52:42 +0000
Message-ID: <532778.patch.00766a5d4fbf@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/00766a5d4fbf94fcc18aae768d72a2ba386e56c0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/laszip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
index 50bc114b7f7e..04c56f831b45 100644
--- a/pkgs/development/python-modules/laszip/default.nix
+++ b/pkgs/development/python-modules/laszip/default.nix
@@ -14,7 +14,7 @@
 }:
 
 buildPythonPackage (finalAttrs: {
-  pname = "laszip-python";
+  pname = "laszip";
   version = "0.3.0";
   pyproject = true;
 
