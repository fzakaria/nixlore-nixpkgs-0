From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] yaziPlugins: update on 2026-03-25
Date: Thu, 26 Mar 2026 03:03:31 +0000
Message-ID: <503577.patch.e0a8f13e41b8@nixpkgs.nixlore.dev>
In-Reply-To: <503577@nixpkgs.nixlore.dev>
References: <503577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503577/commits/e0a8f13e41b878d13cb548da91227b4701b63bcd
X-GitHub-Login: xBLACKICEx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gvfs: 0-unstable-2026-02-16 → 25.5.31-unstable-2026-03-24
  Compare: https://github.com/boydaihungst/gvfs.yazi/compare/9d64595cd5ba669dda27d41a936e748a795e949a...a908b623aef9c93b9921ce9b16cf50f0f3da0091
- mediainfo: 26.1.22-unstable-2026-03-17 → 26.1.22-unstable-2026-03-24
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/26a75daabe768347d45aa65be4c75cfb15772ef2...a7febc034d1a5bef73921d1a2b170224549870bd
- starship: 25.4.8-unstable-2025-12-03 → 25.4.8-unstable-2026-03-22
  Compare: https://github.com/Rolv-Apneseth/starship.yazi/compare/eca186171c5f2011ce62712f95f699308251c749...a83710153ab5625a64ef98d55e6ddad480a3756f

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix      | 6 +++---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix | 6 +++---
 pkgs/by-name/ya/yazi/plugins/starship/default.nix  | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
index 61e834d0a38a..595ee4168cb1 100644
--- a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "gvfs.yazi";
-  version = "0-unstable-2026-02-16";
+  version = "25.5.31-unstable-2026-03-24";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "gvfs.yazi";
-    rev = "9d64595cd5ba669dda27d41a936e748a795e949a";
-    hash = "sha256-KXx0SDcksaA7cM7UonUGVtm1JJEyC1lGja3R+fsHxtY=";
+    rev = "a908b623aef9c93b9921ce9b16cf50f0f3da0091";
+    hash = "sha256-3BM1XT1Kk0nXBwZ76MPfEHoYW0+4NXvB5o6Nlf+VL9g=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index 8b98a1b4b19d..b42a94a1d8e4 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "26.1.22-unstable-2026-03-17";
+  version = "26.1.22-unstable-2026-03-24";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "26a75daabe768347d45aa65be4c75cfb15772ef2";
-    hash = "sha256-tE/ov1lF/bxxVCH00dXuWcjyjYkNpqeiMb0eIZ8Nwj4=";
+    rev = "a7febc034d1a5bef73921d1a2b170224549870bd";
+    hash = "sha256-v/yq7Dyivbf05SJ8Yk3QOkKFixpYkoGMtjuQSrGsN8I=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/starship/default.nix b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
index 79a245de54fd..78670046e3c9 100644
--- a/pkgs/by-name/ya/yazi/plugins/starship/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/starship/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "starship.yazi";
-  version = "25.4.8-unstable-2025-12-03";
+  version = "25.4.8-unstable-2026-03-22";
 
   src = fetchFromGitHub {
     owner = "Rolv-Apneseth";
     repo = "starship.yazi";
-    rev = "eca186171c5f2011ce62712f95f699308251c749";
-    hash = "sha256-xcz2+zepICZ3ji0Hm0SSUBSaEpabWUrIdG7JmxUl/ts=";
+    rev = "a83710153ab5625a64ef98d55e6ddad480a3756f";
+    hash = "sha256-CPRVJVunBLwFLCoj+XfoIIwrrwHxqoElbskCXZgFraw=";
   };
 
   meta = {
