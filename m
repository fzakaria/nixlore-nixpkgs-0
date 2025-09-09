From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins: update on 2025-09-08
Date: Tue, 09 Sep 2025 04:08:57 +0000
Message-ID: <441379.patch.3762fcbe3b9a@nixpkgs.nixlore.dev>
In-Reply-To: <441379@nixpkgs.nixlore.dev>
References: <441379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441379/commits/3762fcbe3b9aaf1ffc1c79ca05a1908677fd048a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- mediainfo: 25.5.31-unstable-2025-08-06 → 25.5.31-unstable-2025-08-28
- recycle-bin: 1.0.0-unstable-2025-08-20 → 0-unstable-2025-09-08
- restore: 25.5.31-unstable-2025-08-12 → 25.5.31-unstable-2025-08-28
- wl-clipboard: 0-unstable-2025-05-22 → 0-unstable-2025-08-30

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix    | 6 +++---
 pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix  | 6 +++---
 pkgs/by-name/ya/yazi/plugins/restore/default.nix      | 6 +++---
 pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix | 7 +++----
 4 files changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
index 3cbdeeb4b1b4..c5692e7db0cf 100644
--- a/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/mediainfo/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "mediainfo.yazi";
-  version = "25.5.31-unstable-2025-08-06";
+  version = "25.5.31-unstable-2025-08-28";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "mediainfo.yazi";
-    rev = "0e2ae47cfb2b7c7a32d714c753b1cebbaa75d127";
-    hash = "sha256-CHigaujMHd1BuYyyxzI5B4ZYQhuH2YZptVVJToq39sY=";
+    rev = "2093ab79d47d750c0b74759d2dd93aff8c7ee5c8";
+    hash = "sha256-GObz6kpBTT1HuWgsAWlbbzCw2GxZGKLTWaUKKztiTaw=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
index 21b1d6b3a886..01a7391a0a28 100644
--- a/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/recycle-bin/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "recycle-bin.yazi";
-  version = "1.0.0-unstable-2025-08-20";
+  version = "0-unstable-2025-09-08";
 
   src = fetchFromGitHub {
     owner = "uhs-robert";
     repo = "recycle-bin.yazi";
-    rev = "52f6fe08f5f42cbae56d8c46abc368560e1e2d6e";
-    hash = "sha256-krZAbL7JRRvJbT+23C6fw8Zbav+8I+bvIFAYrpeNuhw=";
+    rev = "728c0af4111ad043f9361ce6373949b5f9dec4a3";
+    hash = "sha256-XnDiWuKLyI1jszwKTaVnPR8AX3+9mdkkof+V6E8RkR4=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/restore/default.nix b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
index 139dab6fffa0..b39852fb7001 100644
--- a/pkgs/by-name/ya/yazi/plugins/restore/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/restore/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "restore.yazi";
-  version = "25.5.31-unstable-2025-08-12";
+  version = "25.5.31-unstable-2025-08-28";
 
   src = fetchFromGitHub {
     owner = "boydaihungst";
     repo = "restore.yazi";
-    rev = "2a2ba2fbaee72f88054a43723becf66c3cfb892e";
-    hash = "sha256-FqvQuKNH3jjXQ/7N7MsUsOoh9DTreZTjpdQ4lrr2iLk=";
+    rev = "dc40509c03f1c33f1ef008330c6694effe674082";
+    hash = "sha256-Lkt1TB07UqvuTU1JdwfHBSyn7/MOdd+iJawCSrPwXhw=";
   };
 
   meta = {
diff --git a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
index a331f9d045ce..56e8b8b7c624 100644
--- a/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/wl-clipboard/default.nix
@@ -5,13 +5,12 @@
 }:
 mkYaziPlugin {
   pname = "wl-clipboard.yazi";
-  version = "0-unstable-2025-05-22";
+  version = "0-unstable-2025-08-30";
 
   installPhase = ''
     runHook preInstall
 
     cp -r . $out
-    mv $out/init.lua $out/main.lua
 
     runHook postInstall
   '';
@@ -19,8 +18,8 @@ mkYaziPlugin {
   src = fetchFromGitHub {
     owner = "grappas";
     repo = "wl-clipboard.yazi";
-    rev = "c4edc4f6adf088521f11d0acf2b70610c31924f0";
-    hash = "sha256-jlZgN93HjfK+7H27Ifk7fs0jJaIdnOyY1wKxHz1wX2c=";
+    rev = "e9a38e47d07549968019702bdafdc4ed07151b7d";
+    hash = "sha256-3PRQl4TvuOe5DwVi1gmtmfTOEVZWRayijIbnPgaR3L8=";
   };
 
   meta = {
