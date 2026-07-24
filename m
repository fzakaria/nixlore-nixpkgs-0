From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cheating-daddy: 0.7.0 -> 0.8.0
Date: Fri, 24 Jul 2026 18:10:28 +0000
Message-ID: <545333.patch.095e9edbc647@nixpkgs.nixlore.dev>
In-Reply-To: <545333@nixpkgs.nixlore.dev>
References: <545333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545333/commits/095e9edbc6479000fc069a13b010f4f460b2bd98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/cheating-daddy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/cheating-daddy/package.nix b/pkgs/by-name/ch/cheating-daddy/package.nix
index 8e5a93b24519..e9005d62b3e0 100644
--- a/pkgs/by-name/ch/cheating-daddy/package.nix
+++ b/pkgs/by-name/ch/cheating-daddy/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "cheating-daddy";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "sohzm";
     repo = "cheating-daddy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/xH3tBnZAnDr/EbewtJc0WpBirW1Obn6tka7NP0ovAc=";
+    hash = "sha256-EOAvKy9pJo4+x4xVpW10bRyyyuU5xvp0CmWfyLNvqkw=";
   };
 
   patches = [
@@ -27,7 +27,7 @@ buildNpmPackage (finalAttrs: {
     ./bump-yauzl.patch
   ];
 
-  npmDepsHash = "sha256-p26yEuIiK7baeAxf06E+cmuzl45NS2WOmWNeFfTplQA=";
+  npmDepsHash = "sha256-8Ah27MVHhhlNxiv5OOamqKzoVvLbW94SeDuPor+GyRA=";
 
   nativeBuildInputs = [
     copyDesktopItems
