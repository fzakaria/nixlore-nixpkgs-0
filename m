From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-assistant: 2.10.12 -> 2.10.13
Date: Sun, 22 Nov 2026 05:44:45 +0000
Message-ID: <591600.patch.3ef6f4b38934@nixpkgs.nixlore.dev>
In-Reply-To: <591600@nixpkgs.nixlore.dev>
References: <591600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591600/commits/3ef6f4b389346e18bb418db3879c1c40a65b1a74
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.12...2.10.13

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.13
---
 pkgs/by-name/mu/music-assistant/package.nix   | 4 ++--
 pkgs/by-name/mu/music-assistant/providers.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index 5ad3c1caa336..2a0161b46524 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,14 +82,14 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.12";
+  version = "2.10.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-Hk8GFCkmwPZ4oFwSWa28zoHnYsoDrXBAj+2W7OKhuKI=";
+    hash = "sha256-OGAn3uDek22Scq8IFDH7ylceHoIGXHRD6GtKPpdgIVE=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 1fd21007a0ae..0545da170d15 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.12";
+  version = "2.10.13";
   builtins = [
     "builtin"
     "coverartarchive"
