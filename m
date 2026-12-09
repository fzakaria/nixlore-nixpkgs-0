From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud-client: 35.0.4 -> 35.0.5
Date: Wed, 09 Dec 2026 13:13:17 +0000
Message-ID: <599825.patch.af05906d351c@nixpkgs.nixlore.dev>
In-Reply-To: <599825@nixpkgs.nixlore.dev>
References: <599825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599825/commits/af05906d351c045e917312055d5c69a3c4dab993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nextcloud-releases/desktop/compare/v35.0.4...v35.0.5

Changelog: https://github.com/nextcloud/desktop/releases/tag/v35.0.5
---
 pkgs/by-name/ne/nextcloud-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/nextcloud-client/package.nix b/pkgs/by-name/ne/nextcloud-client/package.nix
index 61a531d19d00..321c0707872d 100644
--- a/pkgs/by-name/ne/nextcloud-client/package.nix
+++ b/pkgs/by-name/ne/nextcloud-client/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nextcloud-client";
-  version = "35.0.4";
+  version = "35.0.5";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "nextcloud-releases";
     repo = "desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AhnFN2I/fJES84X1++U7D5uQQho/81AaxDmIoeogz40=";
+    hash = "sha256-fs3vNxlAPYbTdxBJ6ECF3le8oyMQqB/hZi1LmjljmyI=";
   };
 
   __structuredAttrs = true;
