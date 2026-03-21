From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] noweb: remove legacy tlType, pkgs attributes
Date: Sat, 21 Mar 2026 21:20:37 +0000
Message-ID: <502036.patch.891013517c5b@nixpkgs.nixlore.dev>
In-Reply-To: <502036@nixpkgs.nixlore.dev>
References: <502036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502036/commits/891013517c5bf21a8da8c7f6eab40ced1d487245
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noweb/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/no/noweb/package.nix b/pkgs/by-name/no/noweb/package.nix
index 1c9f1bb2795e..4d59bb8e3e5a 100644
--- a/pkgs/by-name/no/noweb/package.nix
+++ b/pkgs/by-name/no/noweb/package.nix
@@ -88,11 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
     "tex"
   ];
 
-  passthru = {
-    tlType = "run";
-    pkgs = [ finalAttrs.finalPackage.tex ];
-  };
-
   meta = {
     description = "Simple, extensible literate-programming tool";
     homepage = "https://www.cs.tufts.edu/~nr/noweb";
