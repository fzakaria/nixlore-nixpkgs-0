From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slibGuile: 3c2 -> 3c3
Date: Wed, 23 Sep 2026 00:52:27 +0000
Message-ID: <566054.patch.30ea0931daaf@nixpkgs.nixlore.dev>
In-Reply-To: <566054@nixpkgs.nixlore.dev>
References: <566054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566054/commits/30ea0931daaffd4f18d8c95ac22ca38eb995ea5b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/slib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/slib/default.nix b/pkgs/development/libraries/slib/default.nix
index 9a3a35fd9f83..2d6f1e9a3d19 100644
--- a/pkgs/development/libraries/slib/default.nix
+++ b/pkgs/development/libraries/slib/default.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "slib";
-  version = "3c2";
+  version = "3c3";
 
   src = fetchurl {
     url = "https://groups.csail.mit.edu/mac/ftpdir/scm/${pname}-${version}.zip";
-    hash = "sha256-eQbY4gHcGOl5RaYaxiznkuyTm2fQvMIwc+ABGsJWGgQ=";
+    hash = "sha256-dd6Qm6QvGvLRrANutSosfGvmLmHsDUUoCUVTkNoI2UI=";
   };
 
   patches = [
