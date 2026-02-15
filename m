From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goffice: 0.10.59 -> 0.10.61
Date: Sun, 15 Feb 2026 10:44:15 +0000
Message-ID: <490626.patch.940142dd3d71@nixpkgs.nixlore.dev>
In-Reply-To: <490626@nixpkgs.nixlore.dev>
References: <490626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490626/commits/940142dd3d716e3a72336967f2e516147a5d2cda
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goffice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goffice/package.nix b/pkgs/by-name/go/goffice/package.nix
index c4b32ac0115e..c766983d0ce7 100644
--- a/pkgs/by-name/go/goffice/package.nix
+++ b/pkgs/by-name/go/goffice/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goffice";
-  version = "0.10.59";
+  version = "0.10.61";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/goffice/${lib.versions.majorMinor finalAttrs.version}/goffice-${finalAttrs.version}.tar.xz";
-    hash = "sha256-sI9xczJVlLcfu+pHajC1sxIMPa3/XAom0UDk5SSRZiI=";
+    hash = "sha256-VYWX/Zylm5P/VidQIY0efqjsPI0O1qXMCWqnFe+QmhU=";
   };
 
   nativeBuildInputs = [
