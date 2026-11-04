From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] catgirldownloader: 0.5 -> 0.6.1
Date: Wed, 04 Nov 2026 08:03:53 +0000
Message-ID: <583038.patch.c7b95bfdccb1@nixpkgs.nixlore.dev>
In-Reply-To: <583038@nixpkgs.nixlore.dev>
References: <583038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583038/commits/c7b95bfdccb16665d34313e815bc92733efd4e27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catgirldownloader/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/catgirldownloader/package.nix b/pkgs/by-name/ca/catgirldownloader/package.nix
index 9c9a542d9c5e..13441efc3473 100644
--- a/pkgs/by-name/ca/catgirldownloader/package.nix
+++ b/pkgs/by-name/ca/catgirldownloader/package.nix
@@ -14,7 +14,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "catgirldownloader";
-  version = "0.5";
+  version = "0.6.1";
 
   __structuredAttrs = true;
   pyproject = false;
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "NyarchLinux";
     repo = "CatgirlDownloader";
     tag = finalAttrs.version;
-    hash = "sha256-+RyQOgqPZN3AnVdd5mtgppQ/z51VIEeEsiW2RFTnVbk=";
+    hash = "sha256-SuPsQQjMg+4xB4tIhrNirM17/iX23zxTILYeWQ4a2qk=";
   };
 
   nativeBuildInputs = [
