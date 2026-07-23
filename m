From: "petalmaya" <rinslolss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seamonkey: drop gtk2 dependency
Date: Thu, 23 Jul 2026 13:31:35 +0000
Message-ID: <544860.patch.fb5d30a7e3d7@nixpkgs.nixlore.dev>
In-Reply-To: <544860@nixpkgs.nixlore.dev>
References: <544860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544860/commits/fb5d30a7e3d7252310d4a13bc37daf44fba6388c
X-GitHub-Login: petalmaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seamonkey/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/se/seamonkey/package.nix b/pkgs/by-name/se/seamonkey/package.nix
index 114a96b9cce2..32a47be98fac 100644
--- a/pkgs/by-name/se/seamonkey/package.nix
+++ b/pkgs/by-name/se/seamonkey/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   gtk3,
-  gtk2,
   gdk-pixbuf,
   dbus-glib,
   libx11,
@@ -44,7 +43,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk2
     gtk3
     gdk-pixbuf
     dbus-glib
