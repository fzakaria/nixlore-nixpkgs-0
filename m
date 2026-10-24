From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.73.1700 -> 2.74.1712
Date: Sat, 24 Oct 2026 23:11:34 +0000
Message-ID: <578558.patch.2a79a4dac894@nixpkgs.nixlore.dev>
In-Reply-To: <578558@nixpkgs.nixlore.dev>
References: <578558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578558/commits/2a79a4dac8946bcf68532f44c1a819277024b36b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index 6829a9254303..de9501ff3d58 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.73.1700";
+  version = "2.74.1712";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-nY+GDz7lIm/+aannjhHhOd1yWhOPJd+CfjikGtW388I=";
+    hash = "sha256-fKLNx5cTVA3mcq9KRRe3HrHltwhCYaVv5lVUVIJKa5I=";
   };
 
   dontConfigure = true;
