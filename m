From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.image: 2.20.0 -> 2.20.1
Date: Mon, 07 Sep 2026 11:12:11 +0000
Message-ID: <560841.patch.0f2f703081fb@nixpkgs.nixlore.dev>
In-Reply-To: <560841@nixpkgs.nixlore.dev>
References: <560841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560841/commits/0f2f703081fb633026ac1f7cf41dbaee734faa10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/image/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/image/default.nix b/pkgs/development/octave-modules/image/default.nix
index e09b93e71bbe..29d8adbfa633 100644
--- a/pkgs/development/octave-modules/image/default.nix
+++ b/pkgs/development/octave-modules/image/default.nix
@@ -9,11 +9,11 @@
 
 buildOctavePackage rec {
   pname = "image";
-  version = "2.20.0";
+  version = "2.20.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-X42X7X99GM6FSoF0u/gZ6eOnA7zRyyyosa0Vue8ylSI=";
+    sha256 = "sha256-tLaGXn9l7lucJUppEovxDpOzi8J/W8W5c/7zACF/xyU=";
   };
 
   nativeOctavePkgTestInputs = [
