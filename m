From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: update on 2026-04-03
Date: Fri, 03 Apr 2026 20:34:23 +0000
Message-ID: <506392.patch.b9d6ccac06e5@nixpkgs.nixlore.dev>
In-Reply-To: <506392@nixpkgs.nixlore.dev>
References: <506392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506392/commits/b9d6ccac06e5395aff368ea36610900051ded6d6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- gvfs: 25.5.31-unstable-2026-03-24 → 25.5.31-unstable-2026-03-29
  Compare: https://github.com/boydaihungst/gvfs.yazi/compare/a908b623aef9c93b9921ce9b16cf50f0f3da0091...3abc0a258f9d7aeaa453a2d0d6e103c5a305953d
- mediainfo: 26.1.22-unstable-2026-03-24 → 26.1.22-unstable-2026-03-31
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/a7febc034d1a5bef73921d1a2b170224549870bd...75f93be8f153709a22b798105462de6105f54d90
---
 pkgs/by-name/ya/yazi/plugins/gvfs/default.nix      | 6 +++---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
index 595ee4168cb1..3a7652c8b276 100644
--- a/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/gvfs/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "gvfs.yazi";
-  version = "25.5.31-unstable-2026-03-24";
+  version = "25.5.31-unstable-2026-03-29";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "gvfs.yazi";
-    rev = "a908b623aef9c93b9921ce9b16cf50f0f3da0091";
-    hash = "sha256-3BM1XT1Kk0nXBwZ76MPfEHoYW0+4NXvB5o6Nlf+VL9g=";
+    rev = "3abc0a258f9d7aeaa453a2d0d6e103c5a305953d";
+    hash = "sha256-UHneVJ+YXyDuPrZS+PZbs9n9h+VN5M2QG36FdprBkJc=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index b42a94a1d8e4..9184688477ea 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "26.1.22-unstable-2026-03-24";
+  version = "26.1.22-unstable-2026-03-31";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "a7febc034d1a5bef73921d1a2b170224549870bd";
-    hash = "sha256-v/yq7Dyivbf05SJ8Yk3QOkKFixpYkoGMtjuQSrGsN8I=";
+    rev = "75f93be8f153709a22b798105462de6105f54d90";
+    hash = "sha256-G3Nh56OdQInByHDQbI+yFe0s2fEaQlejLdakcoJFf4I=";
   };
 
   meta = {
