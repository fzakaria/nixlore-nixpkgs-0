From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moralerspace: 1.1.0 -> 2.0.0
Date: Sat, 30 Aug 2025 07:08:24 +0000
Message-ID: <438534.patch.4f8fb005d257@nixpkgs.nixlore.dev>
In-Reply-To: <438534@nixpkgs.nixlore.dev>
References: <438534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438534/commits/4f8fb005d257b608a77b980cd280a511b53c91f9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yuru7/moralerspace/releases/tag/v2.0.0
---
 pkgs/by-name/mo/moralerspace-hw/package.nix      | 2 +-
 pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix | 2 +-
 pkgs/by-name/mo/moralerspace-jpdoc/package.nix   | 2 +-
 pkgs/by-name/mo/moralerspace/package.nix         | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/moralerspace-hw/package.nix b/pkgs/by-name/mo/moralerspace-hw/package.nix
index 4438c390136a..c65121dec1c4 100644
--- a/pkgs/by-name/mo/moralerspace-hw/package.nix
+++ b/pkgs/by-name/mo/moralerspace-hw/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceHW_v${finalAttrs.version}.zip";
-    hash = "sha256-V02Lp7bWKjUGhFJ5fOTVrk74ei0T5UtITQeHZ4OHytw=";
+    hash = "sha256-gd195o0acZL8AhGvcLLQYxd1VWvUYjpVRMOT5D7zDME=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix b/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix
index ad5938447a3f..1f2a7bffc05f 100644
--- a/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix
+++ b/pkgs/by-name/mo/moralerspace-hwjpdoc/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceHWJPDOC_v${finalAttrs.version}.zip";
-    hash = "sha256-rYDx3MMjxnmp/o6nRc5/bIEkwvMP9gmwm6R//3KwoLk=";
+    hash = "sha256-t8dp+SwndHxBA5YE2TYTWP6x3MgczbMXQ6oNvMD0ycU=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/mo/moralerspace-jpdoc/package.nix b/pkgs/by-name/mo/moralerspace-jpdoc/package.nix
index 66897d80990e..538c2d8497ad 100644
--- a/pkgs/by-name/mo/moralerspace-jpdoc/package.nix
+++ b/pkgs/by-name/mo/moralerspace-jpdoc/package.nix
@@ -11,7 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchzip {
     url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/MoralerspaceJPDOC_v${finalAttrs.version}.zip";
-    hash = "sha256-oeTRnDSp9sbicMmaybX7xue1u7dSpAqUv8XTOUrzEjE=";
+    hash = "sha256-FDiWiqIAFoiA1SFCv7ff5kCfPcKTbSxxGBWHOljQYVg=";
   };
 
   installPhase = ''
diff --git a/pkgs/by-name/mo/moralerspace/package.nix b/pkgs/by-name/mo/moralerspace/package.nix
index 29e1c399a7fe..a4422078e7d0 100644
--- a/pkgs/by-name/mo/moralerspace/package.nix
+++ b/pkgs/by-name/mo/moralerspace/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "moralerspace";
-  version = "1.1.0";
+  version = "2.0.0";
 
   src = fetchzip {
     url = "https://github.com/yuru7/moralerspace/releases/download/v${finalAttrs.version}/Moralerspace_v${finalAttrs.version}.zip";
-    hash = "sha256-sItgkidfmOPKtMx8+eaVFn8hK9cRxYShIsNXTh5dJfk=";
+    hash = "sha256-RWpJt59Yvt/nhu6xeyR3eJKRaw+477ZXAPztt7Clt7Q=";
   };
 
   installPhase = ''
