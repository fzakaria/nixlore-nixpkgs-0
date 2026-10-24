From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swayimg: 5.6 -> 5.7
Date: Sat, 24 Oct 2026 15:57:22 +0000
Message-ID: <578361.patch.980c5e956c50@nixpkgs.nixlore.dev>
In-Reply-To: <578361@nixpkgs.nixlore.dev>
References: <578361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578361/commits/980c5e956c50051b2db16a9ad783b9e799e263d6
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swayimg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix
index f43f83b9d08c..30ccfd7900bb 100644
--- a/pkgs/by-name/sw/swayimg/package.nix
+++ b/pkgs/by-name/sw/swayimg/package.nix
@@ -31,17 +31,18 @@
   bash-completion,
   testers,
   nix-update-script,
+  minizip-ng,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swayimg";
-  version = "5.6";
+  version = "5.7";
 
   src = fetchFromGitHub {
     owner = "artemsen";
     repo = "swayimg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R+tdrKnQXLMu+nrcZRiH9SoiMYoV2LTFHS+jYXLJb7g=";
+    hash = "sha256-peRcF/r45Nb/EAJaIM7xxgjK9M2guvXlhYYrfkm2svM=";
   };
 
   strictDeps = true;
@@ -85,6 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     luajit
     openexr
     openjpeg
+    minizip-ng
   ];
 
   passthru = {
