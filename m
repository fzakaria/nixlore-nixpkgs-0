From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.snuffleupagus: 0.14.0 -> 0.15.0
Date: Fri, 04 Dec 2026 20:31:24 +0000
Message-ID: <597639.patch.1bb53ae12364@nixpkgs.nixlore.dev>
In-Reply-To: <597639@nixpkgs.nixlore.dev>
References: <597639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597639/commits/1bb53ae12364865752ab695cb8d12dd95f509c9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 78e41b6a298f57eb4402f7978d17decd563e54c9)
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
