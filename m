From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 18.0.2 -> 19.0.0
Date: Sat, 21 Mar 2026 08:47:27 +0000
Message-ID: <501889.patch.b2d8b70f250c@nixpkgs.nixlore.dev>
In-Reply-To: <501889@nixpkgs.nixlore.dev>
References: <501889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501889/commits/b2d8b70f250cc870afdc445a3619233cf23e450b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e816fa3ee8ebf909c172d03cf2b1364cf7634764)
---
 pkgs/development/tools/qtcreator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 9d48b3853bf4..0b43868223e5 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -33,10 +33,10 @@
 }:
 let
   pname = "qtcreator";
-  version = "18.0.2";
+  version = "19.0.0";
   src = fetchurl {
     url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-HP9kIjMjS23dQDidBeSQWAj5j9RDQhh/6RCSkKBJLIg=";
+    hash = "sha256-9/ab0AdGKkYGeHwTDoNYPbRBbfYnv3d9M5RPI8rqz20=";
   };
   goModules =
     (buildGoModule {
