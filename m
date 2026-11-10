From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-mic: 2.2.10 -> 2.2.11
Date: Tue, 10 Nov 2026 19:15:41 +0000
Message-ID: <586334.patch.d4f0a34207b8@nixpkgs.nixlore.dev>
In-Reply-To: <586334@nixpkgs.nixlore.dev>
References: <586334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586334/commits/d4f0a34207b883c978cb669ed97d673ecf6eb359
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c280f033afedb6461c5f2d25a9574575211a369)
---
 pkgs/by-name/an/android-mic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-mic/package.nix b/pkgs/by-name/an/android-mic/package.nix
index d079a15a2413..a336350e3571 100644
--- a/pkgs/by-name/an/android-mic/package.nix
+++ b/pkgs/by-name/an/android-mic/package.nix
@@ -24,13 +24,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "android-mic";
-  version = "2.2.10";
+  version = "2.2.11";
 
   src = fetchFromGitHub {
     owner = "teamclouday";
     repo = "AndroidMic";
     tag = finalAttrs.version;
-    hash = "sha256-cJIA3JMh0pHf3zUDfPK4tqv5fIuNoPdUbEsrEnIepP8=";
+    hash = "sha256-gACK6Zh3u7MGyqrCUU7ymV617izVADI194dxc76f1GE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/RustApp";
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '`git rev-parse --short HEAD`' '"${finalAttrs.version}"'
   '';
 
-  cargoHash = "sha256-tsgRqVVR2P8PTgb04CHj2dVDdMa7sFTqPptOAgzxl2g=";
+  cargoHash = "sha256-mWYxBUl3GgoBEAxThku/eJkLusomIalborG0SneMjjA=";
 
   __structuredAttrs = true;
   strictDeps = true;
