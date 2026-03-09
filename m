From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megapixels: 2.0.0 -> 2.1.0
Date: Mon, 09 Mar 2026 05:08:28 +0000
Message-ID: <498127.patch.4d112a3eb390@nixpkgs.nixlore.dev>
In-Reply-To: <498127@nixpkgs.nixlore.dev>
References: <498127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498127/commits/4d112a3eb39012b810fdf1655f0de507fcb1bdce
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/megapixels-org/Megapixels/-/compare/2.0.0...2.1.0

Changelog: https://gitlab.com/megapixels-org/Megapixels/-/tags/2.1.0
---
 pkgs/by-name/me/megapixels/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/megapixels/package.nix b/pkgs/by-name/me/megapixels/package.nix
index f24c692dca1c..31ec3e7593fb 100644
--- a/pkgs/by-name/me/megapixels/package.nix
+++ b/pkgs/by-name/me/megapixels/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitLab,
   glib,
+  gperf,
   meson,
   ninja,
   pkg-config,
@@ -41,17 +42,18 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "megapixels";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitLab {
     owner = "megapixels-org";
     repo = "Megapixels";
     tag = finalAttrs.version;
-    hash = "sha256-tuAMp92166WZJfGIEzEWal9BExzQJoYodd2uZHhqEuQ=";
+    hash = "sha256-fnG8fei3x0UkWJWBm8rB2r9bcKOhtFxG0Zaq+qjd7dE=";
   };
 
   nativeBuildInputs = [
     glib
+    gperf
     meson
     ninja
     pkg-config
