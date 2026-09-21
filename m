From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swipeaerospace: 0.3.1 -> 0.3.3
Date: Mon, 21 Sep 2026 09:02:46 +0000
Message-ID: <565468.patch.3c7459547130@nixpkgs.nixlore.dev>
In-Reply-To: <565468@nixpkgs.nixlore.dev>
References: <565468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565468/commits/3c74595471309f5cabce8e3fd07560944e9755c4
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/MediosZ/SwipeAeroSpace/releases/tag/v0.3.3
Diff: https://github.com/MediosZ/SwipeAeroSpace/compare/v0.3.1...v0.3.3
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 9566311cf313..cd1f284e59a8 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -76,7 +76,7 @@ let
       CFBundlePackageType = "APPL";
       CFBundleShortVersionString = version;
       CFBundleSupportedPlatforms = [ "MacOSX" ];
-      CFBundleVersion = "18";
+      CFBundleVersion = "21";
       LSApplicationCategoryType = "public.app-category.developer-tools";
       LSMinimumSystemVersion = "13.5";
       LSUIElement = true;
@@ -85,7 +85,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "swipeaerospace";
-  version = "0.3.1";
+  version = "0.3.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MediosZ";
     repo = "SwipeAeroSpace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-468QGWjbRtA9Fml6jjeJZBTCUEp227cQPckqwyLK0dM=";
+    hash = "sha256-lEWbZ/FvxtlY4VnFRk//tDeVrW9+udyJ+hbUsG61jhI=";
   };
 
   # Keep SettingsView unchanged, but open it through a regular WindowGroup.
