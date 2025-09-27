From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.es-client: 8.18.2 -> 8.19.3
Date: Sat, 27 Sep 2025 16:04:51 +0000
Message-ID: <446687.patch.b3800d96fe9d@nixpkgs.nixlore.dev>
In-Reply-To: <446687@nixpkgs.nixlore.dev>
References: <446687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446687/commits/b3800d96fe9dcf367600117261752715087d4627
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/es-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/es-client/default.nix b/pkgs/development/python-modules/es-client/default.nix
index 1f02da027f90..5652deaaa725 100644
--- a/pkgs/development/python-modules/es-client/default.nix
+++ b/pkgs/development/python-modules/es-client/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "es-client";
-  version = "8.18.2";
+  version = "8.19.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "untergeek";
     repo = "es_client";
     tag = "v${version}";
-    hash = "sha256-siB17xVRS/eeKOsJcWdh4foOHXbeV8wwRclXDHodADM=";
+    hash = "sha256-Jk50oBZVYyfTnzngboF08A9blLpko8a7tOy9xOwDfEw=";
   };
 
   pythonRelaxDeps = true;
