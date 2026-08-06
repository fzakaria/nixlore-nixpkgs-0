From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgit: 26.1.045 -> 26.1.050
Date: Thu, 06 Aug 2026 01:36:31 +0000
Message-ID: <549714.patch.f5d26ab68c66@nixpkgs.nixlore.dev>
In-Reply-To: <549714@nixpkgs.nixlore.dev>
References: <549714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549714/commits/f5d26ab68c66ba8465725a16e4d0dfa1270043f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartgit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 31b2e7a59f43..c358a08e788a 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "smartgit";
-  version = "26.1.045";
+  version = "26.1.050";
 
   src = fetchurl {
     url = "https://download.smartgit.dev/smartgit/smartgit-${
       builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version
     }-no-git-linux-amd64.tar.gz";
-    hash = "sha256-eROBWhH/VLGBEakAKukyGSyHJ9tyPXPQaZTb/3UIa6U=";
+    hash = "sha256-qPScqvGvbUv1soSvM0qKHJBKsvVpOSKXscOriVm+HI4=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
