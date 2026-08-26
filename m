From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dataconf: 3.6.0 -> 3.7.0
Date: Wed, 26 Aug 2026 23:53:13 +0000
Message-ID: <556861.patch.d411a299af39@nixpkgs.nixlore.dev>
In-Reply-To: <556861@nixpkgs.nixlore.dev>
References: <556861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556861/commits/d411a299af39f6f761403b5f5c54b08950a80b12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dataconf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dataconf/default.nix b/pkgs/development/python-modules/dataconf/default.nix
index 390cd97e0c14..ad2cdc3fb90a 100644
--- a/pkgs/development/python-modules/dataconf/default.nix
+++ b/pkgs/development/python-modules/dataconf/default.nix
@@ -11,7 +11,7 @@
 }:
 let
   pname = "dataconf";
-  version = "3.6.0";
+  version = "3.7.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -30,7 +30,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-hcZi8n290GZkgIM074Z1Ne2gOS5WDmX8fPR+BJGZyzU=";
+    hash = "sha256-YUt1iLQ7zSnYGbJMWCvl2MZ82k2XR8gccwrnynnuDqo=";
   };
 
   pythonImportsCheck = [ "dataconf" ];
