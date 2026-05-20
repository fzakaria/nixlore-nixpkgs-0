From: "Phillip Seeber" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pixinsight: 1.9.4-20260512 -> 1.9.4-20260522
Date: Wed, 20 May 2026 08:38:56 +0000
Message-ID: <522180.patch.28f358614d44@nixpkgs.nixlore.dev>
In-Reply-To: <522180@nixpkgs.nixlore.dev>
References: <522180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522180/commits/28f358614d4416d818949f0a2bb3805e63c8ea53
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index 75d49ddfc54f..c4a133d7e783 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -10,12 +10,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.4-20260512";
+  version = "1.9.4-20260522";
 
   src = requireFile {
     name = "PI-linux-x64-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-VRJjPsVpJIYzvCmnXaNA4Kx868T22AoPqZ+lJEGAQn4=";
+    hash = "sha256-+mMVAleBO5zVAOLfbvi2xedF5aTxzZoZl3UY6HzWW7I=";
   };
 
   nativeBuildInputs = [
