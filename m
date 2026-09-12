From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrgb-plugin-hardwaresync: 1.0rc2 -> 1.0
Date: Sat, 12 Sep 2026 10:47:18 +0000
Message-ID: <562557.patch.2ee372a4df7d@nixpkgs.nixlore.dev>
In-Reply-To: <562557@nixpkgs.nixlore.dev>
References: <562557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562557/commits/2ee372a4df7da95873751237c5f819dad9dea8ed
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
index c95bd80acd94..4c264c5bce53 100644
--- a/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
+++ b/pkgs/by-name/op/openrgb-plugin-hardwaresync/package.nix
@@ -7,17 +7,18 @@
   lm_sensors,
   pkg-config,
   qt6Packages,
+  git,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrgb-plugin-hardwaresync";
-  version = "1.0rc2";
+  version = "1.0";
 
   src = fetchFromGitLab {
     owner = "OpenRGBDevelopers";
     repo = "OpenRGBHardwareSyncPlugin";
-    tag = "release_candidate_${finalAttrs.version}";
-    hash = "sha256-t5NPlmCg0btHpD/hpHSwDRl8LjVoOiT89WoOm3PmhXA=";
+    tag = "release_${finalAttrs.version}";
+    hash = "sha256-aqcx3E3t7WEvOPtS7nfvn9jUURE5MhRcL6+HrkZIY6o=";
     fetchSubmodules = true;
   };
 
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     qt6Packages.qmake
     qt6Packages.wrapQtAppsHook
+    git
   ];
 
   meta = {
