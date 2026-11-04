From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] catgirldownloader: 0.5 -> 0.6.1
Date: Wed, 04 Nov 2026 10:08:22 +0000
Message-ID: <583126.patch.3b223f9916f0@nixpkgs.nixlore.dev>
In-Reply-To: <583126@nixpkgs.nixlore.dev>
References: <583126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583126/commits/3b223f9916f077eea1503cbda36ac81dee7facef
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirldownloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catgirldownloader/package.nix b/pkgs/by-name/ca/catgirldownloader/package.nix
index dee8faeabde2..940362b9d8be 100644
--- a/pkgs/by-name/ca/catgirldownloader/package.nix
+++ b/pkgs/by-name/ca/catgirldownloader/package.nix
@@ -14,7 +14,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "catgirldownloader";
-  version = "0.5";
+  version = "0.6.1";
 
   pyproject = false;
 
@@ -22,7 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "NyarchLinux";
     repo = "CatgirlDownloader";
     tag = finalAttrs.version;
-    hash = "sha256-+RyQOgqPZN3AnVdd5mtgppQ/z51VIEeEsiW2RFTnVbk=";
+    hash = "sha256-SuPsQQjMg+4xB4tIhrNirM17/iX23zxTILYeWQ4a2qk=";
   };
 
   nativeBuildInputs = [
