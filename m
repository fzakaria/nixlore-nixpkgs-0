From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.python-xmp-toolkit: 2.0.2 -> 2.1.0
Date: Tue, 17 Nov 2026 09:42:30 +0000
Message-ID: <589427.patch.b2c518d28f51@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/b2c518d28f514b31c076117feadf59bde7a06626
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python-xmp-toolkit/python-xmp-toolkit/compare/5692bdf8dac3581a0d5fb3c5aeb29be0ab6a54fc...5692bdf8dac3581a0d5fb3c5aeb29be0ab6a54fc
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
