From: "Jess Sullivan" <jess@sulliwood.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unnaturalscrollwheels: 1.4.0 -> 1.4.2
Date: Fri, 25 Sep 2026 22:36:50 +0000
Message-ID: <566995.patch.cb8dac22c3d2@nixpkgs.nixlore.dev>
In-Reply-To: <566995@nixpkgs.nixlore.dev>
References: <566995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566995/commits/cb8dac22c3d2a1ca0550f715728b019a06879273
X-GitHub-Login: Jesssullivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picks up the macOS 26 sleep/wake freeze and dashboard crash fix
(tagged 1.4.1, which has no release page) and the 1.4.2 Apple Events
entitlement removal and DMG signing fix.

Changelog: https://github.com/ther0n/UnnaturalScrollWheels/releases/tag/1.4.2
Diff: https://github.com/ther0n/UnnaturalScrollWheels/compare/1.4.0...1.4.2
---
 pkgs/by-name/un/unnaturalscrollwheels/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unnaturalscrollwheels/package.nix b/pkgs/by-name/un/unnaturalscrollwheels/package.nix
index b32bb240f5d7..fd1753eb3235 100644
--- a/pkgs/by-name/un/unnaturalscrollwheels/package.nix
+++ b/pkgs/by-name/un/unnaturalscrollwheels/package.nix
@@ -7,11 +7,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "unnaturalscrollwheels";
-  version = "1.4.0";
+  version = "1.4.2";
 
   src = fetchurl {
     url = "https://github.com/ther0n/UnnaturalScrollWheels/releases/download/${finalAttrs.version}/UnnaturalScrollWheels-${finalAttrs.version}.dmg";
-    hash = "sha256-KJQnV/XWM+JpW3O29nyGo64Jte6Gw3I54bXfFSAkUrc=";
+    hash = "sha256-t1w+XrsT+UBT5ZPTP04QGTJ9fLYDQiFL6uZaq3hD64g=";
   };
   sourceRoot = ".";
 
