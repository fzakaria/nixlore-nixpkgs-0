From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.wxpython: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:28 +0000
Message-ID: <471686.patch.c09a0f9db4d4@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/c09a0f9db4d42bc4fc888108af2f581d80ee19dc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wxpython/4.2.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index 28dde7031672..bcb2c5bce16a 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -185,6 +185,5 @@ buildPythonPackage rec {
       lgpl2Plus
       wxWindowsException31
     ];
-    maintainers = with lib.maintainers; [ hexa ];
   };
 }
