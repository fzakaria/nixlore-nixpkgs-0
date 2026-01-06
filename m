From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.f3d: 3.4.0 -> 3.4.1
Date: Tue, 06 Jan 2026 12:45:58 +0000
Message-ID: <477427.patch.a9e49f3f329a@nixpkgs.nixlore.dev>
In-Reply-To: <477427@nixpkgs.nixlore.dev>
References: <477427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477427/commits/a9e49f3f329a7880b3d0caf08367cb500d7f61f7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/f3d-app/f3d/compare/v3.4.0...v3.4.1

Changelog: https://github.com/f3d-app/f3d/releases/tag/v3.4.1
---
 pkgs/by-name/f3/f3d/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 283bb8c3a639..9c31664fdfca 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation rec {
   pname = "f3d";
-  version = "3.4.0";
+  version = "3.4.1";
 
   outputs = [ "out" ] ++ lib.optionals withManual [ "man" ];
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "f3d-app";
     repo = "f3d";
     tag = "v${version}";
-    hash = "sha256-lkcTdudTskrHk+a/8w/4eTpRELvzuwECztp/lRlft6Y=";
+    hash = "sha256-2Kcy9CF0K9jBfVc944i289jbMQdQWXW+gOiaHHchF6U=";
     fetchLFS = true;
   };
 
