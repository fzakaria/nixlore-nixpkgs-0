From: "kulczwoj" <kulczwoj.git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixinsight: 1.9.5-20260927 -> 1.9.6-20261029
Date: Fri, 30 Oct 2026 11:18:08 +0000
Message-ID: <580936.patch.dad8bc010708@nixpkgs.nixlore.dev>
In-Reply-To: <580936@nixpkgs.nixlore.dev>
References: <580936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580936/commits/dad8bc0107088c51372c84969c3480f74f3c4c8c
X-GitHub-Login: kulczwoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixinsight/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pixinsight/default.nix b/pkgs/by-name/pi/pixinsight/default.nix
index 19fba2960dd2..7ff62c71e974 100644
--- a/pkgs/by-name/pi/pixinsight/default.nix
+++ b/pkgs/by-name/pi/pixinsight/default.nix
@@ -9,12 +9,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pixinsight";
-  version = "1.9.5-20260927";
+  version = "1.9.6-20261029";
 
   src = requireFile {
     name = "PI-linux-x64-gpu-${finalAttrs.version}-c.tar.xz";
     url = "http://pixinsight.com";
-    hash = "sha256-xbC6971cSWkqDNnB6UTTL+Aj0nTHzZNUSWqKjQpnaow=";
+    hash = "sha256-kVaJ+oCPpwqlDqm88S9ASJ2b9GQDvmsxqjqyOC9zLjw=";
   };
 
   nativeBuildInputs = [
