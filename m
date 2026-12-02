From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: 0.10.6.1 -> 0.10.6.1-rc.1
Date: Wed, 02 Dec 2026 13:18:05 +0000
Message-ID: <596603.patch.27ec6ab7ae39@nixpkgs.nixlore.dev>
In-Reply-To: <596603@nixpkgs.nixlore.dev>
References: <596603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596603/commits/27ec6ab7ae39fee53115c5442910df3a0b4a7919
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index 52a826b1dd8e..20015ebc495a 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -78,7 +78,7 @@ let
 
   xrdp = stdenv.mkDerivation rec {
     pname = "xrdp";
-    version = "0.10.6.1";
+    version = "0.10.6.1-rc.1";
 
     src = applyPatches {
       inherit version;
@@ -89,7 +89,7 @@ let
         repo = "xrdp";
         rev = "v${version}";
         fetchSubmodules = true;
-        hash = "sha256-yvPgIgM2NxAp9unlm+XVMGqpbHKsTKn33k6RvscdymU=";
+        hash = "sha256-8dvYy7RKKP+KRQD69E+VfAaaWv72b80IiQ2d3NVRGlU=";
       };
     };
 
