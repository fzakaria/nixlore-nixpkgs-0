From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerion: 0.3.5 -> 0.3.6
Date: Thu, 12 Nov 2026 03:46:38 +0000
Message-ID: <587009.patch.7a931478d8ca@nixpkgs.nixlore.dev>
In-Reply-To: <587009@nixpkgs.nixlore.dev>
References: <587009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587009/commits/7a931478d8ca5065c14483863b121fddcb123912
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerion-creds/package.nix | 2 +-
 pkgs/by-name/ae/aerion/package.nix       | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ae/aerion-creds/package.nix b/pkgs/by-name/ae/aerion-creds/package.nix
index 458a04b36998..7f13592654b1 100644
--- a/pkgs/by-name/ae/aerion-creds/package.nix
+++ b/pkgs/by-name/ae/aerion-creds/package.nix
@@ -6,7 +6,7 @@
 
 let
   # nixpkgs-update: no auto update
-  version = "0.3.5";
+  version = "0.3.6";
 
   archMap = {
     "x86_64-linux" = "x86_64";
diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
index b525d55f38a7..31e8026a038e 100644
--- a/pkgs/by-name/ae/aerion/package.nix
+++ b/pkgs/by-name/ae/aerion/package.nix
@@ -15,13 +15,13 @@
 }:
 
 let
-  version = "0.3.5";
+  version = "0.3.6";
 
   src = fetchFromGitHub {
     owner = "hkdb";
     repo = "aerion";
     rev = "v${version}";
-    hash = "sha256-LeYOgP1aLWBB2lRkaBOMT3LfqXk0uuQxNnkKfooqWC8=";
+    hash = "sha256-0IErTyS47lQWBeSl05KCw1mYM/wbxphN8oImhdbraD4=";
   };
 
   frontend = buildNpmPackage {
@@ -30,7 +30,7 @@ let
 
     sourceRoot = "${src.name}/frontend";
 
-    npmDepsHash = "sha256-a4N34fzmFMZoafX1rXUyeSAm12uV7njfhRkq3KT8h+I=";
+    npmDepsHash = "sha256-wxQKRpzhDJE+vL099FowPGxaEMEi1mDIfdfwxTVWhlc=";
 
     buildPhase = ''
       npm run build
