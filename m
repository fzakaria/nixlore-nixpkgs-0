From: "Dima Ryskin" <dima.ryskin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pango: 1.57.0 -> 1.57.1
Date: Tue, 31 Mar 2026 14:30:18 +0000
Message-ID: <505368.patch.1e64cd130f0d@nixpkgs.nixlore.dev>
In-Reply-To: <505368@nixpkgs.nixlore.dev>
References: <505368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505368/commits/1e64cd130f0d60fc8927bcf605441cb36a62691d
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/blob/8f68873915b281ef5afcf0daa101d08047e305ba/NEWS
---
 pkgs/by-name/pa/pango/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 964396c84070..e05febccd593 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pango";
-  version = "1.57.0";
+  version = "1.57.1";
 
   outputs = [
     "bin"
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/pango/${lib.versions.majorMinor finalAttrs.version}/pango-${finalAttrs.version}.tar.xz";
-    hash = "sha256-iQZAyEHa530649j+iVN4S5MPokGxdCPmEgx7/fi4kec=";
+    hash = "sha256-5l1tEXCA3Drut9i0s7UY9zg6oubPziMRfGI81iR2TC8=";
   };
 
   depsBuildBuild = [
