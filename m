From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/53] cozette: update GitHub owner name
Date: Thu, 30 Apr 2026 00:12:30 +0000
Message-ID: <514908.patch.a69211f5b09d@nixpkgs.nixlore.dev>
In-Reply-To: <514908@nixpkgs.nixlore.dev>
References: <514908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514908/commits/a69211f5b09d7344bbceef226b37aaf0c78cc20e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozette/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cozette/package.nix b/pkgs/by-name/co/cozette/package.nix
index 63c193453a8a..7e2bcf5fd033 100644
--- a/pkgs/by-name/co/cozette/package.nix
+++ b/pkgs/by-name/co/cozette/package.nix
@@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation rec {
   version = "1.30.0";
 
   src = fetchzip {
-    url = "https://github.com/slavfox/Cozette/releases/download/v.${version}/CozetteFonts-v-${
+    url = "https://github.com/the-moonwitch/Cozette/releases/download/v.${version}/CozetteFonts-v-${
       builtins.replaceStrings [ "." ] [ "-" ] version
     }.zip";
     hash = "sha256-Njh6V5wTBKM/1QKmPwG1qiOYyAJSVQXLTBLN03V6DaE=";
@@ -52,8 +52,8 @@ stdenvNoCC.mkDerivation rec {
 
   meta = {
     description = "Bitmap programming font optimized for coziness";
-    homepage = "https://github.com/slavfox/cozette";
-    changelog = "https://github.com/slavfox/Cozette/blob/v.${version}/CHANGELOG.md";
+    homepage = "https://github.com/the-moonwitch/cozette";
+    changelog = "https://github.com/the-moonwitch/Cozette/blob/v.${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ brettlyons ];
