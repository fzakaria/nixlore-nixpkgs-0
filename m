From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.communications: 1.2.7 -> 1.2.8
Date: Thu, 05 Nov 2026 16:41:30 +0000
Message-ID: <583682.patch.afcfed991121@nixpkgs.nixlore.dev>
In-Reply-To: <583682@nixpkgs.nixlore.dev>
References: <583682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583682/commits/afcfed99112105ab08ec1cf505aa611ea997ec46
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/communications/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/communications/default.nix b/pkgs/development/octave-modules/communications/default.nix
index 1a0b256ebe2b..41c34621cd2c 100644
--- a/pkgs/development/octave-modules/communications/default.nix
+++ b/pkgs/development/octave-modules/communications/default.nix
@@ -10,11 +10,11 @@
 
 buildOctavePackage rec {
   pname = "communications";
-  version = "1.2.7";
+  version = "1.2.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    hash = "sha256-UXaoV45mdmA7n2cB8J3S+/8Nt7uhokyv2MVBm+FK5lw=";
+    hash = "sha256-kYJ3+/FcTRA/xe3dm6RnZZDqq73vA4+b7CT44yural4=";
   };
 
   nativeBuildInputs = [
