From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyspf: fix license
Date: Wed, 07 Oct 2026 20:00:35 +0000
Message-ID: <571477.patch.8785cfc225e3@nixpkgs.nixlore.dev>
In-Reply-To: <571477@nixpkgs.nixlore.dev>
References: <571477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571477/commits/8785cfc225e3054ce615d4c680159f2c6df1d88b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyspf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyspf/default.nix b/pkgs/development/python-modules/pyspf/default.nix
index 216e1d09b495..ffa80ec5d305 100644
--- a/pkgs/development/python-modules/pyspf/default.nix
+++ b/pkgs/development/python-modules/pyspf/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage rec {
     homepage = "http://bmsi.com/python/milter.html";
     description = "Python API for Sendmail Milters (SPF)";
     maintainers = [ ];
-    license = lib.licenses.gpl2;
+    license = lib.licenses.psfl;
   };
 }
