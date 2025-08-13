From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkrev: 9.4.1 -> 9.6.1
Date: Wed, 13 Aug 2025 12:50:55 +0000
Message-ID: <433383.patch.63e295be19a6@nixpkgs.nixlore.dev>
In-Reply-To: <433383@nixpkgs.nixlore.dev>
References: <433383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433383/commits/63e295be19a6437846b20b3953561746eba2ba26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkrev/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkrev/package.nix b/pkgs/by-name/tk/tkrev/package.nix
index d440bc9693c7..2ef1bb8a167d 100644
--- a/pkgs/by-name/tk/tkrev/package.nix
+++ b/pkgs/by-name/tk/tkrev/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tkrev";
-  version = "9.4.1";
+  version = "9.6.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/tkcvs/tkrev_${version}.tar.gz";
-    sha256 = "sha256-WHDZPShEB9Q+Bjbb37mogJLUZk2GuWoO8bz+Zydc7i4=";
+    sha256 = "sha256-hWGxxL7ArWPi1uCeigJIccke5vYTLn2OWHR7t8TIrZc=";
   };
 
   buildInputs = [
