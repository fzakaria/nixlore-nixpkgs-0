From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bombsquad: 1.8.6 -> 1.8.10
Date: Thu, 10 Dec 2026 04:54:14 +0000
Message-ID: <600162.patch.1d2ae1281088@nixpkgs.nixlore.dev>
In-Reply-To: <600162@nixpkgs.nixlore.dev>
References: <600162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600162/commits/1d2ae12810881f907c90af66fcd7006d7c8135db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bombsquad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bombsquad/package.nix b/pkgs/by-name/bo/bombsquad/package.nix
index 096f56b6f1b8..95d567bf65c3 100644
--- a/pkgs/by-name/bo/bombsquad/package.nix
+++ b/pkgs/by-name/bo/bombsquad/package.nix
@@ -27,7 +27,7 @@ let
     {
       x86_64-linux = {
         name = "BombSquad_Linux_x86_64";
-        hash = "sha256-7Y29LfPD5xbnmtCscfo7i03QgAnSPGI9WSR1pwBb8kg=";
+        hash = "sha256-djIwSkib3jU+w3yO4vRkQ+J0gcjEnRmDc9Z0B8aPFkU=";
       };
       aarch64-linux = {
         name = "BombSquad_Linux_Arm64";
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Note: This version trails behind the latest version by one since the latest
   # version sometimes gets replaced for minor updates. The builds in /old/ are
   # stable.
-  version = "1.8.6";
+  version = "1.8.10";
 
   src = fetchurl {
     url = "https://files.ballistica.net/bombsquad/builds/old/${archive.name}_${finalAttrs.version}.tar.gz";
