From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.10.9 -> 2.10.11
Date: Fri, 13 Nov 2026 17:36:52 +0000
Message-ID: <587773.patch.05e3ba147a24@nixpkgs.nixlore.dev>
In-Reply-To: <587773@nixpkgs.nixlore.dev>
References: <587773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587773/commits/05e3ba147a2416f151d52a59d9c862965f061d43
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.9...2.10.11

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.11
---
 pkgs/by-name/mu/music-assistant/package.nix   | 5 +++--
 pkgs/by-name/mu/music-assistant/providers.nix | 3 ++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 8a32e004583c..947567a1c033 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,14 +82,14 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.9";
+  version = "2.10.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-li2rdPMT4Jn6DCK6Rc+GJD9l2ggiHFvM3WRcy1eU7fw=";
+    hash = "sha256-h94GhFOewOnyDB2kuNDuUQE5zZAhruq2UJVC5zb5zF4=";
   };
 
   patches = [
@@ -258,6 +258,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
       "local_audio"
       "mpd"
       "msx_bridge"
+      "musiccast"
       "opensubsonic"
       "plex"
       "plex_connect"
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index a1e0861567d2..d6f5733de4f9 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.9";
+  version = "2.10.11";
   builtins = [
     "builtin"
     "coverartarchive"
@@ -32,6 +32,7 @@
     airplay =
       ps: with ps; [
         pyatv
+        srptools
       ];
     airplay_receiver = ps: [
     ];
