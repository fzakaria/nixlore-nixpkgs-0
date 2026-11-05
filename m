From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roon-server: 2.74.1712 -> 2.74.1719
Date: Thu, 05 Nov 2026 15:40:16 +0000
Message-ID: <583665.patch.b189ac3e7364@nixpkgs.nixlore.dev>
In-Reply-To: <583665@nixpkgs.nixlore.dev>
References: <583665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583665/commits/b189ac3e73645d85a2ac983753b2661fb353216a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roon-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roon-server/package.nix b/pkgs/by-name/ro/roon-server/package.nix
index de9501ff3d58..bd0d630ec5f6 100644
--- a/pkgs/by-name/ro/roon-server/package.nix
+++ b/pkgs/by-name/ro/roon-server/package.nix
@@ -16,7 +16,7 @@
   stdenv,
 }:
 let
-  version = "2.74.1712";
+  version = "2.74.1719";
   urlVersion = builtins.replaceStrings [ "." ] [ "0" ] version;
 in
 stdenv.mkDerivation {
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://download.roonlabs.com/updates/production/RoonServer_linuxx64_${urlVersion}.tar.bz2";
-    hash = "sha256-fKLNx5cTVA3mcq9KRRe3HrHltwhCYaVv5lVUVIJKa5I=";
+    hash = "sha256-r5/CeKL6WcUW7BCF1dUCB4OwAiRwAqOV34h7mz3qySc=";
   };
 
   dontConfigure = true;
