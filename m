From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taktuk: 3.7.7 -> 3.7.8
Date: Mon, 22 Sep 2025 15:33:38 +0000
Message-ID: <445251.patch.2727137b7155@nixpkgs.nixlore.dev>
In-Reply-To: <445251@nixpkgs.nixlore.dev>
References: <445251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445251/commits/2727137b71556c53f24264788439dac9557e419a
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taktuk/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ta/taktuk/package.nix b/pkgs/by-name/ta/taktuk/package.nix
index 32cd20582323..94e9eb2233ad 100644
--- a/pkgs/by-name/ta/taktuk/package.nix
+++ b/pkgs/by-name/ta/taktuk/package.nix
@@ -7,8 +7,8 @@
   buildPackages,
 }:
 
-stdenv.mkDerivation {
-  version = "3.7.7";
+stdenv.mkDerivation (finalAttrs: {
+  version = "3.7.8";
   pname = "taktuk";
 
   nativeBuildInputs = [
@@ -22,8 +22,8 @@ stdenv.mkDerivation {
     domain = "gitlab.inria.fr";
     owner = "taktuk";
     repo = "taktuk";
-    rev = "dcd763e389a414f540b43674cbc63752176f1ce3"; # does not tag releases
-    hash = "sha256-CerOBn1VDiKFLaW2WXv6wLxfcqy1H3dlF70lrequbog=";
+    tag = "version-${finalAttrs.version}";
+    hash = "sha256-/Xr2Jl3WbL68ZunBpko7jLbgAbDkERnrtuJnS0m59qY=";
   };
 
   preBuild = ''
@@ -53,4 +53,4 @@ stdenv.mkDerivation {
     maintainers = [ lib.maintainers.bzizou ];
     platforms = lib.platforms.linux;
   };
-}
+})
