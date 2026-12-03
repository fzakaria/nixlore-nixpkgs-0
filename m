From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.snuffleupagus: 0.14.0 -> 0.15.0
Date: Thu, 03 Dec 2026 22:24:39 +0000
Message-ID: <597235.patch.78e41b6a298f@nixpkgs.nixlore.dev>
In-Reply-To: <597235@nixpkgs.nixlore.dev>
References: <597235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597235/commits/78e41b6a298f57eb4402f7978d17decd563e54c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/snuffleupagus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/php-packages/snuffleupagus/default.nix b/pkgs/development/php-packages/snuffleupagus/default.nix
index 9fc131c92ec6..8dcc5f7ce2c8 100644
--- a/pkgs/development/php-packages/snuffleupagus/default.nix
+++ b/pkgs/development/php-packages/snuffleupagus/default.nix
@@ -10,13 +10,13 @@
 
 buildPecl (finalAttrs: {
   pname = "snuffleupagus";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "jvoisin";
     repo = "snuffleupagus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pSLJsAi6Ex5E8ZeNuIlXSFutBbBMmvYdUzosFNSzqfg=";
+    hash = "sha256-zliGhlbqIUBMf/ZDzDciXybOQdLC7a3e2ZzGsShYtO4=";
   };
 
   buildInputs = [
