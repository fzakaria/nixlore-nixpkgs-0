From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant-desktop: 0.7.4 -> 0.8.0
Date: Sun, 29 Nov 2026 20:40:15 +0000
Message-ID: <595214.patch.39fc20401dfa@nixpkgs.nixlore.dev>
In-Reply-To: <595214@nixpkgs.nixlore.dev>
References: <595214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595214/commits/39fc20401dfa485f24eb388ac4864f75d74b540a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 3750c921e282..c814cd8e7f3c 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -33,13 +33,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.7.4";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-u5drVmNaTbLq5pTyWfZ6ZsgH72GlDTpngaIRN1k3UcA=";
+    hash = "sha256-UvoRsQPoATdpgLe4QTepXU4I36hORNRxQ35lcJTwexc=";
   };
 
   patches = [
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-6VUVcGJruHO8tZYwksYBtRAR+6zXb0FrxI7q2b9k6W4=";
+  cargoHash = "sha256-2pLvJc8+Voikk8h03ybi6QGbC4NaKhzp/PTW4BSX+mQ=";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
