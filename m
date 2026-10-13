From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.petl: 1.7.28 -> 1.7.29
Date: Tue, 13 Oct 2026 15:50:02 +0000
Message-ID: <573637.patch.3adb008a25aa@nixpkgs.nixlore.dev>
In-Reply-To: <573637@nixpkgs.nixlore.dev>
References: <573637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573637/commits/3adb008a25aa277176d31b85aee662b2dc0ed3a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/petl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
index d5d48657625f..d4b85432e043 100644
--- a/pkgs/development/python-modules/petl/default.nix
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "petl";
-  version = "1.7.28";
+  version = "1.7.29";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "petl-developers";
     repo = "petl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DhhhjHwMR6QYD/yJ+v50RHGsUlRe3OhEvGDX6GQe+uM=";
+    hash = "sha256-1pfnjdosPN06eYJEY5ez8Ckngy0tNF5/5oLmSESBuNY=";
   };
 
   build-system = [
