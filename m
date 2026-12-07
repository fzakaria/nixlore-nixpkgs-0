From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: 2.8.1 -> 2.8.2
Date: Mon, 07 Dec 2026 03:27:20 +0000
Message-ID: <598574.patch.7976ab2171db@nixpkgs.nixlore.dev>
In-Reply-To: <598574@nixpkgs.nixlore.dev>
References: <598574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598574/commits/7976ab2171dbb672f5853ece50e0a6958c83a35e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udiskie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index 4779e2728320..8ad5ca895f30 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "udiskie";
-  version = "2.8.1";
+  version = "2.8.2";
 
   pyproject = true;
 
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "coldfix";
     repo = "udiskie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nK+8dZkx9QlBnODcLYUGPd0Tq6I1iO/gfThSJVz0YSA=";
+    hash = "sha256-g8w7SK/utZJF1zlcnqg06M304372SKD17aQxbmw59uE=";
   };
 
   patches = [
