From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: add pkg-config, switch to latest eigen
Date: Mon, 06 Apr 2026 09:16:39 +0000
Message-ID: <507219.patch.e42601bc581c@nixpkgs.nixlore.dev>
In-Reply-To: <507219@nixpkgs.nixlore.dev>
References: <507219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507219/commits/e42601bc581c0ddc17a0a1c1ac8dd209ef84a804
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/kstars/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ks/kstars/package.nix b/pkgs/by-name/ks/kstars/package.nix
index 299572ec0504..cd721406c6f7 100644
--- a/pkgs/by-name/ks/kstars/package.nix
+++ b/pkgs/by-name/ks/kstars/package.nix
@@ -5,8 +5,9 @@
   fetchpatch2,
   cfitsio,
   cmake,
+  pkg-config,
   curl,
-  eigen_3_4_0,
+  eigen,
   gsl,
   indi-full,
   kdePackages,
@@ -35,13 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
     kdoctools
     wrapQtAppsHook
     cmake
+    pkg-config
   ];
 
   buildInputs = with kdePackages; [
     breeze-icons
     cfitsio
     curl
-    eigen_3_4_0
+    eigen
     gsl
     indi-full
     kconfig
