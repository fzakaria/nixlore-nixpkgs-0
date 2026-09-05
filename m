From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slibGuile: 3c1 -> 3c2
Date: Sat, 05 Sep 2026 15:40:56 +0000
Message-ID: <560236.patch.92776aa550cf@nixpkgs.nixlore.dev>
In-Reply-To: <560236@nixpkgs.nixlore.dev>
References: <560236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560236/commits/92776aa550cf594cf1d575c6ab15fc91e5348d29
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/slib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/slib/default.nix b/pkgs/development/libraries/slib/default.nix
index 6c19dba5762f..9a3a35fd9f83 100644
--- a/pkgs/development/libraries/slib/default.nix
+++ b/pkgs/development/libraries/slib/default.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation rec {
   pname = "slib";
-  version = "3c1";
+  version = "3c2";
 
   src = fetchurl {
     url = "https://groups.csail.mit.edu/mac/ftpdir/scm/${pname}-${version}.zip";
-    hash = "sha256-wvjrmOYFMN9TIRmF1LQDtul6epaYM8Gm0b+DVh2gx4E=";
+    hash = "sha256-eQbY4gHcGOl5RaYaxiznkuyTm2fQvMIwc+ABGsJWGgQ=";
   };
 
   patches = [
