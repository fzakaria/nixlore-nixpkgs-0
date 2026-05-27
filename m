From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bambu-studio: drop unused binutils and pcre
Date: Wed, 27 May 2026 14:35:02 +0000
Message-ID: <524870.patch.13b979d75662@nixpkgs.nixlore.dev>
In-Reply-To: <524870@nixpkgs.nixlore.dev>
References: <524870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524870/commits/13b979d75662827615c1de6dd22f87e6296ba71d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fb1e5d791c54fdf7b376b5571eb3381647e8ae7)
---
 pkgs/by-name/ba/bambu-studio/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
index e4508434282f..de5cdb840016 100644
--- a/pkgs/by-name/ba/bambu-studio/package.nix
+++ b/pkgs/by-name/ba/bambu-studio/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  binutils,
   fetchFromGitHub,
   cmake,
   ninja,
@@ -35,7 +34,6 @@
   openvdb,
   openexr,
   opencv,
-  pcre,
   systemd,
   onetbb,
   webkitgtk_4_1,
@@ -85,7 +83,6 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    binutils
     boost183
     cereal
     cgal_5
@@ -112,7 +109,6 @@ stdenv.mkDerivation (finalAttrs: {
     opencascade-occt_7_6
     openexr
     openvdb
-    pcre
     onetbb
     webkitgtk_4_1
     wxGTK'
