From: "Gin Sanches" <comgsanches@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ovito: add wrapGAppsHook3 to nativeBuildInputs
Date: Mon, 06 Apr 2026 21:22:59 +0000
Message-ID: <507382.patch.9c2c5601e4f4@nixpkgs.nixlore.dev>
In-Reply-To: <507382@nixpkgs.nixlore.dev>
References: <507382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507382/commits/9c2c5601e4f428ebb4fafb538b16e06739f51e0a
X-GitHub-Login: ginsanches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovito/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
index e64ad9d32100..601a1b90ce0b 100644
--- a/pkgs/by-name/ov/ovito/package.nix
+++ b/pkgs/by-name/ov/ovito/package.nix
@@ -18,6 +18,7 @@
   imagemagick,
   copyDesktopItems,
   nix-update-script,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     qt6Packages.wrapQtAppsHook
+    wrapGAppsHook3
     imagemagick
     copyDesktopItems
   ];
