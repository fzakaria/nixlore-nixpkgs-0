From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zapfast: 0.21.1 -> 0.21.3
Date: Fri, 20 Nov 2026 18:17:54 +0000
Message-ID: <590945.patch.d14d23b0c67a@nixpkgs.nixlore.dev>
In-Reply-To: <590945@nixpkgs.nixlore.dev>
References: <590945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590945/commits/d14d23b0c67a615977a04e0295662182c17d15d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zapfast/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zapfast/package.nix b/pkgs/by-name/za/zapfast/package.nix
index 189b611ca9c9..692fef0115c2 100644
--- a/pkgs/by-name/za/zapfast/package.nix
+++ b/pkgs/by-name/za/zapfast/package.nix
@@ -37,7 +37,7 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "zapfast";
-  version = "0.21.1";
+  version = "0.21.3";
 
   __structuredAttrs = true;
 
@@ -45,10 +45,10 @@ rustPlatform.buildRustPackage rec {
     owner = "crmne";
     repo = "zapfast";
     tag = "v${version}";
-    hash = "sha256-nY1v8fY+4vOLFOEwHRnhY3lTlrQRLyljilLHE97/kGY=";
+    hash = "sha256-eDXn2wSXK7zYx+6ZUBP2r2ovjsGzHxR3G7REq+ermQY=";
   };
 
-  cargoHash = "sha256-s4VlJGDoDSr/WeGprNbg6ewqywpMbwXk2gEei3nCsqI=";
+  cargoHash = "sha256-dL+TQNzkk3iQt4GvCotqgA3QBO4gXDZGLpxQ6mond0Q=";
 
   nativeBuildInputs = [
     pkg-config
