From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud-client: 35.0.3 -> 35.0.4
Date: Wed, 09 Dec 2026 17:13:20 +0000
Message-ID: <599934.patch.3a636eba8148@nixpkgs.nixlore.dev>
In-Reply-To: <599934@nixpkgs.nixlore.dev>
References: <599934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599934/commits/3a636eba8148a39e39d18e5e72072b0f1cb8f684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54851f94b850a264fb670f7d93d64c4c00a174d6)
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 1cac98e041cd..9dc685c72937 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -25,7 +25,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextcloud-client";
-  version = "35.0.3";
+  version = "35.0.4";
 
   outputs = [
     "out"
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yvgy8As5V+OeBed9wIOPGb0gkl7VezHK4HqoJ/PK0T8=";
+    hash = "sha256-AhnFN2I/fJES84X1++U7D5uQQho/81AaxDmIoeogz40=";
   };
 
   __structuredAttrs = true;
