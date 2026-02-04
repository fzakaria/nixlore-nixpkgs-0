From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuxedo-rs: remove mrcjkb from maintainers
Date: Wed, 04 Feb 2026 19:14:11 +0000
Message-ID: <487022.patch.92cd0d102693@nixpkgs.nixlore.dev>
In-Reply-To: <487022@nixpkgs.nixlore.dev>
References: <487022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487022/commits/92cd0d1026937fd0e47a3ef33f85dacef0966be4
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/tuxedo-rs.nix | 4 +++-
 pkgs/by-name/ta/tailor-gui/package.nix        | 1 -
 pkgs/by-name/tu/tuxedo-rs/package.nix         | 1 -
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/tuxedo-rs.nix b/nixos/modules/services/hardware/tuxedo-rs.nix
index aa292f305151..7fd96d7705ef 100644
--- a/nixos/modules/services/hardware/tuxedo-rs.nix
+++ b/nixos/modules/services/hardware/tuxedo-rs.nix
@@ -49,5 +49,7 @@ in
     ]
   );
 
-  meta.maintainers = with lib.maintainers; [ mrcjkb ];
+  meta.maintainers = with lib.maintainers; [
+    xaverdh
+  ];
 }
diff --git a/pkgs/by-name/ta/tailor-gui/package.nix b/pkgs/by-name/ta/tailor-gui/package.nix
index 2370a71f85b7..f4cb6a9089d2 100644
--- a/pkgs/by-name/ta/tailor-gui/package.nix
+++ b/pkgs/by-name/ta/tailor-gui/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/AaronErhardt/tuxedo-rs";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      mrcjkb
       xaverdh
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/tu/tuxedo-rs/package.nix b/pkgs/by-name/tu/tuxedo-rs/package.nix
index d498219fcc7c..ab63ec33baae 100644
--- a/pkgs/by-name/tu/tuxedo-rs/package.nix
+++ b/pkgs/by-name/tu/tuxedo-rs/package.nix
@@ -43,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/AaronErhardt/tuxedo-rs";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      mrcjkb
       xaverdh
     ];
     platforms = lib.platforms.linux;
