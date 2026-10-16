From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 20.0.1 -> 20.0.2
Date: Fri, 16 Oct 2026 23:52:48 +0000
Message-ID: <575043.patch.558cd1c353ab@nixpkgs.nixlore.dev>
In-Reply-To: <575043@nixpkgs.nixlore.dev>
References: <575043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575043/commits/558cd1c353ab0fb0b558129b4ce7a56ac1f3491d
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/qt-creator/qt-creator/releases/tag/v20.0.2
---
 pkgs/by-name/qt/qtcreator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
index 332dc2b396a9..ed320cf16a5c 100644
--- a/pkgs/by-name/qt/qtcreator/package.nix
+++ b/pkgs/by-name/qt/qtcreator/package.nix
@@ -21,10 +21,10 @@
 }:
 let
   pname = "qtcreator";
-  version = "20.0.1";
+  version = "20.0.2";
   src = fetchurl {
     url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-XsO8zwbumhkFqHYKyfunoShWcvFAqX4MUsniSNkFGrg=";
+    hash = "sha256-8FBSeHkkVNj6GvAp0Fh4sRJ3PcnWdQPI+WcctnsHv+o=";
   };
   goModules =
     (buildGoModule {
