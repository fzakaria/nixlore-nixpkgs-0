From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] harper-desktop: 2.6.0 -> 2.7.0
Date: Sun, 26 Jul 2026 02:12:13 +0000
Message-ID: <545822.patch.361604858346@nixpkgs.nixlore.dev>
In-Reply-To: <545822@nixpkgs.nixlore.dev>
References: <545822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545822/commits/3616048583461d39985ce52f0c044f3c6623c56a
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Automattic/harper/compare/v2.6.0...v2.7.0

Changelog: https://github.com/Automattic/harper/releases/tag/v2.7.0
---
 pkgs/by-name/ha/harper-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/harper-desktop/package.nix b/pkgs/by-name/ha/harper-desktop/package.nix
index 2e8c73c5e5d7..98448c621860 100644
--- a/pkgs/by-name/ha/harper-desktop/package.nix
+++ b/pkgs/by-name/ha/harper-desktop/package.nix
@@ -8,14 +8,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "harper-desktop";
-  version = "2.6.0";
+  version = "2.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://github.com/Automattic/harper/releases/download/v${finalAttrs.version}/Harper_${finalAttrs.version}_universal.dmg";
-    hash = "sha256-GmLLL+i+b07Hl5I9+n8H2BRp1bdcZJ9sf7/I0lPwqdw=";
+    hash = "sha256-/hVrBnfCun4nmx1k8eJZHdP5pZBJ52GpKkjt9gJ8FC0=";
   };
 
   sourceRoot = ".";
