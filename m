From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] newsflash: 5.0.0 -> 5.1.0
Date: Sun, 17 May 2026 21:02:59 +0000
Message-ID: <521371.patch.3a913a50eda4@nixpkgs.nixlore.dev>
In-Reply-To: <521371@nixpkgs.nixlore.dev>
References: <521371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521371/commits/3a913a50eda4c69d54ad541eb44a33faab4f7fdd
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.com/news-flash/news_flash_gtk/-/compare/v.5.0.0...v.5.1.0
---
 pkgs/by-name/ne/newsflash/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index 90cac89cbd88..8cc89ada545e 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -16,6 +16,7 @@
   gtk4,
   gtksourceview5,
   libadwaita,
+  libseccomp,
   libxml2,
   openssl,
   sqlite,
@@ -28,18 +29,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newsflash";
-  version = "5.0.0";
+  version = "5.1.0";
 
   src = fetchFromGitLab {
     owner = "news-flash";
     repo = "news_flash_gtk";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-y03N4Gqc8zmfT/zBQWyQ8Kptmwrw48PpurZCQ6Fxmm8=";
+    hash = "sha256-BfzrnTyMLFiM+aHtrppvl/j/fjB4TbEkbl/yHYOnXa8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Wij+RPtzaSqT4iwrRdqFjZd8kAfBbOGl4cPgrtBUOFI=";
+    hash = "sha256-4z2RGelDhi4RmVQ/+Ba340Pm05x4ruaRYAtJ1HuRHqA=";
   };
 
   postPatch = ''
@@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     gtksourceview5
     libadwaita
+    libseccomp
     libxml2
     openssl
     sqlite
