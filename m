From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-xmp-toolkit: 2.0.2 -> 2.1.0
Date: Fri, 27 Nov 2026 07:55:55 +0000
Message-ID: <594007.patch.3a5c9bd62061@nixpkgs.nixlore.dev>
In-Reply-To: <594007@nixpkgs.nixlore.dev>
References: <594007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594007/commits/3a5c9bd62061a6be2b877791263c62f37e103f42
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-xmp-toolkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-xmp-toolkit/default.nix b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
index f72eb03c4758..477587296547 100644
--- a/pkgs/development/python-modules/python-xmp-toolkit/default.nix
+++ b/pkgs/development/python-modules/python-xmp-toolkit/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "python-xmp-toolkit";
-  version = "2.0.2";
+  version = "2.1.0";
   format = "setuptools";
 
   # PyPi has version 2.0.1; the tests fail
