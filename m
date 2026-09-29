From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] budgie-desktop-view: 10.10.2 -> 10.10.3
Date: Tue, 29 Sep 2026 12:41:15 +0000
Message-ID: <568241.patch.23375065c1ac@nixpkgs.nixlore.dev>
In-Reply-To: <568241@nixpkgs.nixlore.dev>
References: <568241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568241/commits/23375065c1ac25a417fecdcaaeb35b1d286a8c64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-desktop-view/compare/v10.10.2...v10.10.3
---
 pkgs/by-name/bu/budgie-desktop-view/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-desktop-view/package.nix b/pkgs/by-name/bu/budgie-desktop-view/package.nix
index 4b37d35ef2a2..0c69ac9253a8 100644
--- a/pkgs/by-name/bu/budgie-desktop-view/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop-view/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-desktop-view";
-  version = "10.10.2";
+  version = "10.10.3";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-desktop-view";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XwfNbrK9+FCYtO2tiz5TfHsJmctFbcEaUORiVs/aynE=";
+    hash = "sha256-DRN2a20EdfCFeSLE7tMfXH7mgwY5FayhkLWSxThPSFY=";
   };
 
   nativeBuildInputs = [
@@ -44,8 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     libxfce4windowing
   ];
 
-  mesonFlags = [ (lib.mesonBool "werror" false) ];
-
   passthru = {
     updateScript = nix-update-script { };
   };
