From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixinsight: 1.9.6-20261029 -> 1.9.6-20261119
Date: Sat, 21 Nov 2026 11:13:20 +0000
Message-ID: <591245.patch.3b923c9a8971@nixpkgs.nixlore.dev>
In-Reply-To: <591245@nixpkgs.nixlore.dev>
References: <591245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591245/commits/3b923c9a8971fee1a94f665eb4fbebb21aff6c08
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index 7ff62c71e974..091fea8ae645 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.6-20261029";
+  version = "1.9.6-20261119";
 
   src = requireFile {
     name = "PI-linux-x64-gpu-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-kVaJ+oCPpwqlDqm88S9ASJ2b9GQDvmsxqjqyOC9zLjw=";
+    hash = "sha256-ObpOms9uXwyC2ANZADEZ6kCWoHdgySfwkqdAUwTmmOA=";
   };
 
   nativeBuildInputs = [
