From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] auto-multiple-choice: remove legacy tlType, pkgs attributes
Date: Sun, 24 May 2026 16:33:22 +0000
Message-ID: <523671.patch.5909aede31e5@nixpkgs.nixlore.dev>
In-Reply-To: <523671@nixpkgs.nixlore.dev>
References: <523671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523671/commits/5909aede31e54ccb81121622da620d814c53669f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aaf6a1e1f4911bb3be2d469538411774f356b7ca)
---
 pkgs/by-name/au/auto-multiple-choice/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/au/auto-multiple-choice/package.nix b/pkgs/by-name/au/auto-multiple-choice/package.nix
index 9c754efdfb61..1dd15b5b40c1 100644
--- a/pkgs/by-name/au/auto-multiple-choice/package.nix
+++ b/pkgs/by-name/au/auto-multiple-choice/package.nix
@@ -145,11 +145,6 @@ stdenv.mkDerivation (finalAttrs: {
     perlWithPackages
   ];
 
-  passthru = {
-    tlType = "run";
-    pkgs = [ finalAttrs.finalPackage ];
-  };
-
   meta = {
     description = "Create and manage multiple choice questionnaires with automated marking";
     mainProgram = "auto-multiple-choice";
