From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nwjs: 0.102.1 -> 0.111.1
Date: Sun, 16 Nov 2025 14:36:17 +0000
Message-ID: <462257.patch.f313d1c1cff0@nixpkgs.nixlore.dev>
In-Reply-To: <462257@nixpkgs.nixlore.dev>
References: <462257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462257/commits/f313d1c1cff050159bf27e797bb2d85691d06e68
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nw/nwjs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nw/nwjs/package.nix b/pkgs/by-name/nw/nwjs/package.nix
index 184b032625dc..9e18bf2388df 100644
--- a/pkgs/by-name/nw/nwjs/package.nix
+++ b/pkgs/by-name/nw/nwjs/package.nix
@@ -107,7 +107,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nwjs";
-  version = "0.102.1";
+  version = "0.111.1";
 
   src =
     let
@@ -117,8 +117,8 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://dl.nwjs.io/v${finalAttrs.version}/nwjs-${flavor}v${finalAttrs.version}-linux-${bits}.tar.gz";
       hash =
         {
-          "sdk-x64" = "sha256-jWw5kXYGxu7oen8fK2Q58QPhiBRC6H2ibGXkeUFW2pI=";
-          "x64" = "sha256-WhHV+xj2ngEz+i1ipBhwZD9b0EF/hdi8gMBZw5qYRGA=";
+          "sdk-x64" = "sha256-r1QvA7/1Kf1Jo6MabE1Ia8XGQ4kJXd0nBn7EDRE8Lig=";
+          "x64" = "sha256-fH9tLe7qAM2+kfIe37zjP/wmuataMm4KSopEMRHEdf8=";
         }
         ."${flavor + bits}";
     };
