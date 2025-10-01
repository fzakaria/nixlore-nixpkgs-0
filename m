From: "Peritia" <Peritia@peritia.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nbtexplorer: add modern formatting
Date: Wed, 01 Oct 2025 06:40:30 +0000
Message-ID: <447651.patch.cb2c7288fff7@nixpkgs.nixlore.dev>
In-Reply-To: <447651@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651/commits/cb2c7288fff7528b3b22849a67566f069ad09fb8
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbtexplorer/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nb/nbtexplorer/default.nix b/pkgs/by-name/nb/nbtexplorer/default.nix
index d7664069684e..54068e25f1c6 100644
--- a/pkgs/by-name/nb/nbtexplorer/default.nix
+++ b/pkgs/by-name/nb/nbtexplorer/default.nix
@@ -1,5 +1,10 @@
-{ stdenv, fetchzip, mono, gtk2, lib }:
-
+{
+  stdenv,
+  fetchzip,
+  mono,
+  gtk2,
+  lib,
+}:
 stdenv.mkDerivation rec {
   pname = "nbtexplorer";
   version = "2.8.0";
@@ -10,8 +15,8 @@ stdenv.mkDerivation rec {
     stripRoot = false;
   };
 
-  nativeBuildInputs = [ mono ];
-  buildInputs = [ gtk2 ];
+  nativeBuildInputs = [mono];
+  buildInputs = [gtk2];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -36,8 +41,8 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/jaquadro/NBTExplorer";
     license = licenses.mit;
     platforms = platforms.unix;
-    # I won't call myself a maintainer since this didn't receive updates 
+    # I won't call myself a maintainer since this didn't receive updates
     # in 8 Years but if it ever updates count me in as the maintainer
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [];
   };
 }
