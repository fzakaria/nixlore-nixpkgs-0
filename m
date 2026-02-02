From: "Nick Blumenauer" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtcreator: 18.0.1 -> 18.0.2
Date: Mon, 02 Feb 2026 01:45:20 +0000
Message-ID: <486124.patch.0192efce8ce7@nixpkgs.nixlore.dev>
In-Reply-To: <486124@nixpkgs.nixlore.dev>
References: <486124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486124/commits/0192efce8ce759bebe8d6caf89b3f0e2aa8b43e8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c1a351ff8fb844b638879374c8ee99aa104502f)
---
 pkgs/development/tools/qtcreator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index ca44d1d9e78b..9d48b3853bf4 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -33,10 +33,10 @@
 }:
 let
   pname = "qtcreator";
-  version = "18.0.1";
+  version = "18.0.2";
   src = fetchurl {
     url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
-    hash = "sha256-aQQ2lGfefL4swAk/K8LTfZ6NtNKqXTKblyraXrFzy1E=";
+    hash = "sha256-HP9kIjMjS23dQDidBeSQWAj5j9RDQhh/6RCSkKBJLIg=";
   };
   goModules =
     (buildGoModule {
