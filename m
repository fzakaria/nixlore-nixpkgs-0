From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretroPackages: add meta.teams
Date: Mon, 31 Aug 2026 13:55:28 +0000
Message-ID: <558405.patch.1396daf6242e@nixpkgs.nixlore.dev>
In-Reply-To: <558405@nixpkgs.nixlore.dev>
References: <558405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558405/commits/1396daf6242e1942794f26d711b7a5a5994a5cf3
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #558134, it seems this is needed for `@NixOS/nixpkgs-merge-bot`
to work.
---
 pkgs/by-name/li/libretroPackages/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/package.nix b/pkgs/by-name/li/libretroPackages/package.nix
index 5b2cfe80c563..3fea67669375 100644
--- a/pkgs/by-name/li/libretroPackages/package.nix
+++ b/pkgs/by-name/li/libretroPackages/package.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   stdenvNoCC,
 }:
 
@@ -24,5 +25,6 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Dummy package for the libretro package set";
     platforms = [ ];
+    teams = [ lib.teams.libretro ];
   };
 }
