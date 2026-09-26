From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newflasher: 60 -> 61
Date: Sat, 26 Sep 2026 13:41:02 +0000
Message-ID: <567164.patch.e7a752528924@nixpkgs.nixlore.dev>
In-Reply-To: <567164@nixpkgs.nixlore.dev>
References: <567164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567164/commits/e7a752528924d8b8947650c6ca58452e4ad9ce8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newflasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/newflasher/package.nix b/pkgs/by-name/ne/newflasher/package.nix
index ad7e0ab81095..3b2842119ffb 100644
--- a/pkgs/by-name/ne/newflasher/package.nix
+++ b/pkgs/by-name/ne/newflasher/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newflasher";
-  version = "60";
+  version = "61";
 
   src = fetchFromGitHub {
     owner = "munjeni";
     repo = "newflasher";
     tag = "${finalAttrs.version}";
-    hash = "sha256-YmFY0WPT92f5zN10TEfuRv2mzhEweqeZEpzWCK4otYg=";
+    hash = "sha256-9qEGFzA5sMn+1MOKNTJeBukurzytksXitgXraPL0KDU=";
   };
 
   buildInputs = [
