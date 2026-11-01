From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: 5.2.5 -> 6.0.1
Date: Sun, 01 Nov 2026 17:28:12 +0000
Message-ID: <581848.patch.b55a7e729270@nixpkgs.nixlore.dev>
In-Reply-To: <581848@nixpkgs.nixlore.dev>
References: <581848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581848/commits/b55a7e7292706f2ce682f8760f49528b59594488
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsflash/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index 6b8f0460e2db..083e5e66f0f3 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -18,7 +18,6 @@
   gtksourceview5,
   libadwaita,
   libglycin,
-  libxml2,
   openssl,
   sqlite,
   webkitgtk_6_0,
@@ -29,18 +28,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newsflash";
-  version = "5.2.5";
+  version = "6.0.1";
 
   src = fetchFromGitLab {
     owner = "news-flash";
     repo = "news_flash_gtk";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-oii3/VIV0zivHz/ZscVtJVvPm4SSlzpR+o6t0cS8JO8=";
+    hash = "sha256-M7zPuJyIfjykYlVLmgCildjWmN2T8k4RMNzVQ7oit1g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-hR0rfOOLTVt8FuTG0RT80iO8Tt4UwMZwk/VYsBAoLBw=";
+    hash = "sha256-y6lp3gXapHxWJK41P61jULHxe/MtoYGk2db2tBKM8sw=";
   };
 
   postPatch = ''
@@ -77,7 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     gtksourceview5
     libadwaita
     libglycin
-    libxml2
     openssl
     sqlite
     webkitgtk_6_0
