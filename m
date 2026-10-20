From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant-desktop: 0.7.1 -> 0.7.2
Date: Tue, 20 Oct 2026 04:40:43 +0000
Message-ID: <576233.patch.7e87214ee3bc@nixpkgs.nixlore.dev>
In-Reply-To: <576233@nixpkgs.nixlore.dev>
References: <576233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576233/commits/7e87214ee3bc9b06945e64a1d2a310e9c09fd088
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index fd7bb82b7553..67ce056a8d42 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -33,13 +33,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.7.1";
+  version = "0.7.2";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-GVKjS/WsRKO+4TWvY68KUqc+wjKxMHh8yTM8msqY4yw=";
+    hash = "sha256-ezkSlzZ8GfmpRlh5UA3Ojsh6viyR8/J3tPHDHTq+QVI=";
   };
 
   patches = [
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoRoot = "src-tauri";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
-  cargoHash = "sha256-S1UuP9MGM5Q7DlD/R3zblidUeEru9O72SJpyR4ShQrE=";
+  cargoHash = "sha256-3KEQeUWvWGWujWd3ZAkqEAakDh9vvBQVVKQZjGHNG0s=";
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = finalAttrs.src + "/yarn.lock";
