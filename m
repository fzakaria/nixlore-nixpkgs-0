From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goffice: 0.10.61 -> 0.10.62
Date: Wed, 23 Sep 2026 06:53:52 +0000
Message-ID: <566093.patch.5b29da56e81c@nixpkgs.nixlore.dev>
In-Reply-To: <566093@nixpkgs.nixlore.dev>
References: <566093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566093/commits/5b29da56e81c03b153d1d82ae73ef766a981cd2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goffice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goffice/package.nix b/pkgs/by-name/go/goffice/package.nix
index c766983d0ce7..9fd73c7cbc9d 100644
--- a/pkgs/by-name/go/goffice/package.nix
+++ b/pkgs/by-name/go/goffice/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "goffice";
-  version = "0.10.61";
+  version = "0.10.62";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/goffice/${lib.versions.majorMinor finalAttrs.version}/goffice-${finalAttrs.version}.tar.xz";
-    hash = "sha256-VYWX/Zylm5P/VidQIY0efqjsPI0O1qXMCWqnFe+QmhU=";
+    hash = "sha256-UA6v9QYo+qda2zzVYCNqTbSY2efFLANrePqaV/IYBbM=";
   };
 
   nativeBuildInputs = [
