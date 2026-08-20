From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lookup-license: 0.1.30 -> 0.1.31
Date: Thu, 20 Aug 2026 00:34:48 +0000
Message-ID: <554537.patch.5c35a67f662a@nixpkgs.nixlore.dev>
In-Reply-To: <554537@nixpkgs.nixlore.dev>
References: <554537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554537/commits/5c35a67f662a125c233d121edb1350e97ca83444
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lookup-license/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lookup-license/default.nix b/pkgs/development/python-modules/lookup-license/default.nix
index 611425b902de..f6ccfde500be 100644
--- a/pkgs/development/python-modules/lookup-license/default.nix
+++ b/pkgs/development/python-modules/lookup-license/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lookup-license";
-  version = "0.1.30";
+  version = "0.1.31";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hesa";
     repo = "lookup-license";
     tag = finalAttrs.version;
-    hash = "sha256-zFDqh62bjYkO3Duze3suS8LlrlzuqQes7ZaH+9G+yQ4=";
+    hash = "sha256-0Etl+5j1CZdqGJZywXx4V6kKZheSucAyXkmy0PBgArI=";
   };
 
   build-system = [
