From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] python3Packages.calysto: Remove kranzes from maintainers
Date: Thu, 15 Jan 2026 09:09:26 +0000
Message-ID: <480301.patch.c7da067cdbdd@nixpkgs.nixlore.dev>
In-Reply-To: <480301@nixpkgs.nixlore.dev>
References: <480301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480301/commits/c7da067cdbdd9b5d11ffdb68c7804eba8016cf9b
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/calysto/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/calysto/default.nix b/pkgs/development/python-modules/calysto/default.nix
index 8016ecb7798f..a9e62370f4c3 100644
--- a/pkgs/development/python-modules/calysto/default.nix
+++ b/pkgs/development/python-modules/calysto/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     description = "Tools for Jupyter and Python";
     homepage = "https://github.com/Calysto/calysto";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ kranzes ];
+    maintainers = [ ];
   };
 }
