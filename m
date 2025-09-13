From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ahk_x11: 1.0.5-unstable-2025-09-04 -> 1.0.6
Date: Sat, 13 Sep 2025 07:30:15 +0000
Message-ID: <442560.patch.8c17d0e484fa@nixpkgs.nixlore.dev>
In-Reply-To: <442560@nixpkgs.nixlore.dev>
References: <442560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442560/commits/8c17d0e484facec1018b060eead8f433c7fb27a1
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ah/ahk_x11/package.nix | 6 +++---
 pkgs/by-name/ah/ahk_x11/shards.nix  | 8 ++++----
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ah/ahk_x11/package.nix b/pkgs/by-name/ah/ahk_x11/package.nix
index 1750d7cafdc0..c1cb30dd4c1b 100644
--- a/pkgs/by-name/ah/ahk_x11/package.nix
+++ b/pkgs/by-name/ah/ahk_x11/package.nix
@@ -20,7 +20,7 @@
 # NOTICE: AHK_X11 from this package does not support compiling scripts into portable executables.
 let
   pname = "ahk_x11";
-  version = "1.0.5-unstable-2025-09-04";
+  version = "1.0.6";
 
   inherit (xorg)
     libXinerama
@@ -36,8 +36,8 @@ crystal.buildCrystalPackage {
   src = fetchFromGitHub {
     owner = "phil294";
     repo = "AHK_X11";
-    rev = "f5375887dec3953c4cb3d78271821645bc3840f2";
-    hash = "sha256-GTcbwCVWnC+KP2qLArEUIUMs5S0vpkA4gJHQpWP1TNg=";
+    tag = version;
+    hash = "sha256-t2fGUIG3T8azx22lFhFAkABHwkePv9uThhlH+fwDj8E=";
     fetchSubmodules = true;
   };
 
diff --git a/pkgs/by-name/ah/ahk_x11/shards.nix b/pkgs/by-name/ah/ahk_x11/shards.nix
index d7e82bf7b980..2961987c9413 100644
--- a/pkgs/by-name/ah/ahk_x11/shards.nix
+++ b/pkgs/by-name/ah/ahk_x11/shards.nix
@@ -16,13 +16,13 @@
   };
   gi-crystal = {
     url = "https://github.com/hugopl/gi-crystal.git";
-    rev = "v0.22.1";
-    sha256 = "1bwsr5i6cmvnc72qdnmq4v6grif1hahrc7s6js2ivdrfix72flyg";
+    rev = "v0.23.0";
+    sha256 = "0ykb7sy62036brix12sj416h6gx85liq2kivwkh2cmf71lk02cqr";
   };
   gtk3 = {
     url = "https://github.com/phil294/gtk3.cr.git";
-    rev = "3105fc24ef5e841791f8c30002db998b9c20a677";
-    sha256 = "16sjiyyfprnfmqw8pf58d12sv2x8rnv7kb72k5rmvd67sr6gv8pq";
+    rev = "3e6cdc45c1c39d82c215b4cdf0bbb9b5598460e1";
+    sha256 = "0x25p85kp2f6gbsi36nyddhji7mmmqa7v4xs18bddf3kbgh72nw3";
   };
   harfbuzz = {
     url = "https://github.com/hugopl/harfbuzz.cr.git";
