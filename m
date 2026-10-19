From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-mic: 2.2.10 -> 2.2.11
Date: Mon, 19 Oct 2026 18:01:40 +0000
Message-ID: <576058.patch.0c280f033afe@nixpkgs.nixlore.dev>
In-Reply-To: <576058@nixpkgs.nixlore.dev>
References: <576058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576058/commits/0c280f033afedb6461c5f2d25a9574575211a369
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-mic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-mic/package.nix b/pkgs/by-name/an/android-mic/package.nix
index cf24c6dc257a..77db88526ccc 100644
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
 
