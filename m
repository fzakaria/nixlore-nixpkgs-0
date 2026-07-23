From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stackit-objectstorage: 1.4.0 -> 1.5.0
Date: Thu, 23 Jul 2026 18:09:11 +0000
Message-ID: <544945.patch.209a5bc1bbb4@nixpkgs.nixlore.dev>
In-Reply-To: <544945@nixpkgs.nixlore.dev>
References: <544945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544945/commits/209a5bc1bbb47bb900d9cb1eb1cb88d9c693420f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/stackit-objectstorage/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stackit-objectstorage/default.nix b/pkgs/development/python-modules/stackit-objectstorage/default.nix
index 499da6e5c652..b989e85cefee 100644
--- a/pkgs/development/python-modules/stackit-objectstorage/default.nix
+++ b/pkgs/development/python-modules/stackit-objectstorage/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "stackit-objectstorage";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "stackit_objectstorage";
     inherit (finalAttrs) version;
-    hash = "sha256-SjgStN4QKxmfBhcGqAKQn55TrpsIWHadW9cg+BTIvb4=";
+    hash = "sha256-UO+2jSI0BI5XjZWQsKJlGG1dDXNsk+OUm5vQqgsH2XA=";
   };
 
   build-system = [ hatchling ];
