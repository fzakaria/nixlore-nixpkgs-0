From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xrdp: 0.10.6 -> 0.10.6.1
Date: Mon, 21 Sep 2026 22:14:47 +0000
Message-ID: <565663.patch.c147d1664297@nixpkgs.nixlore.dev>
In-Reply-To: <565663@nixpkgs.nixlore.dev>
References: <565663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565663/commits/c147d1664297bf650a366d617d966629e714f582
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/neutrinolabs/xrdp/releases/tag/v0.10.6.1
(cherry picked from commit d43b3e1112c1e585e7b261f01129341b75392049)
---
 pkgs/by-name/xr/xrdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index 922867b7a7a4..ee5b7cdc2f6c 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -78,7 +78,7 @@ let
 
   xrdp = stdenv.mkDerivation rec {
     pname = "xrdp";
-    version = "0.10.6";
+    version = "0.10.6.1";
 
     src = applyPatches {
       inherit version;
@@ -89,7 +89,7 @@ let
         repo = "xrdp";
         rev = "v${version}";
         fetchSubmodules = true;
-        hash = "sha256-BoIpWafUWznRHN8BaZmld8vVbZtywaGiooGPnDtDCjM=";
+        hash = "sha256-yvPgIgM2NxAp9unlm+XVMGqpbHKsTKn33k6RvscdymU=";
       };
     };
 
