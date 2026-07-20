From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: 0.10.6 -> 0.10.6.1-rc.1
Date: Mon, 20 Jul 2026 03:20:30 +0000
Message-ID: <543689.patch.fcfc1591d1f1@nixpkgs.nixlore.dev>
In-Reply-To: <543689@nixpkgs.nixlore.dev>
References: <543689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543689/commits/fcfc1591d1f1b19093071fa8773f718373414b59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xrdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index ff484fd150ce..20015ebc495a 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -78,7 +78,7 @@ let
 
   xrdp = stdenv.mkDerivation rec {
     pname = "xrdp";
-    version = "0.10.6";
+    version = "0.10.6.1-rc.1";
 
     src = applyPatches {
       inherit version;
@@ -89,7 +89,7 @@ let
         repo = "xrdp";
         rev = "v${version}";
         fetchSubmodules = true;
-        hash = "sha256-BoIpWafUWznRHN8BaZmld8vVbZtywaGiooGPnDtDCjM=";
+        hash = "sha256-8dvYy7RKKP+KRQD69E+VfAaaWv72b80IiQ2d3NVRGlU=";
       };
     };
 
