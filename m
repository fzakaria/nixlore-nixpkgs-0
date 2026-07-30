From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.9.9 -> 2.9.10
Date: Thu, 30 Jul 2026 15:59:21 +0000
Message-ID: <547439.patch.7c1d9528ed31@nixpkgs.nixlore.dev>
In-Reply-To: <547439@nixpkgs.nixlore.dev>
References: <547439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547439/commits/7c1d9528ed3196c27424f89332d0794692834808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.9.9...2.9.10

Changelog: https://github.com/music-assistant/server/releases/tag/2.9.10
---
 pkgs/by-name/mu/music-assistant/package.nix   | 5 +++--
 pkgs/by-name/mu/music-assistant/providers.nix | 4 +---
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 11a55d3ed405..16260e110379 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -40,7 +40,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.9.9";
+  version = "2.9.10";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -48,7 +48,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-ooe+QW+7S5LCgpin5/2g4L8+UDtr4TGZRpeR5F/tqZo=";
+    hash = "sha256-v9xFW83/v8CjKa04oql1yGQKB58VQtFmXZTN/KMN/gM=";
   };
 
   patches = [
@@ -195,6 +195,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "dlna"
       "fastmcp_server"
       "jellyfin"
+      "heos"
       "mpd"
       "msx_bridge"
       "opensubsonic"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 9ac2b0a5ec6f..e21bc88f9efc 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.9.9";
+  version = "2.9.10";
   builtins = [
     "builtin"
     "coverartarchive"
@@ -148,8 +148,6 @@
     ];
     lrclib = ps: [
     ];
-    motherearthradio = ps: [
-    ];
     mpd =
       ps: with ps; [
         python-mpd2
