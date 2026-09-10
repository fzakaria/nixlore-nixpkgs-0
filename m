From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.granian: 2.8.1 -> 2.8.2
Date: Thu, 10 Sep 2026 22:16:53 +0000
Message-ID: <562005.patch.581e1afa3db0@nixpkgs.nixlore.dev>
In-Reply-To: <562005@nixpkgs.nixlore.dev>
References: <562005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562005/commits/581e1afa3db0d8d0614e497f66d3927050839f86
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/emmett-framework/granian/releases/tag/v2.8.2
---
 pkgs/development/python-modules/granian/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/granian/default.nix b/pkgs/development/python-modules/granian/default.nix
index fa74e22922ea..c6e455ebff6c 100644
--- a/pkgs/development/python-modules/granian/default.nix
+++ b/pkgs/development/python-modules/granian/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "granian";
-  version = "2.8.1";
+  version = "2.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "emmett-framework";
     repo = "granian";
     tag = "v${version}";
-    hash = "sha256-OCVy8OH+jt4a6fjJhtQG8BODulmVb4XFY4LDxMLgmZY=";
+    hash = "sha256-VFU9X3LY9KyZfDg0GE7mc+yIi+mb97GbijAebJkAbqM=";
   };
 
   # Granian forces a custom allocator for all the things it runs,
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "granian";
     inherit version src;
-    hash = "sha256-YnQf9mJ0ujL7hq3LW3jTJfwNIzrwD5Z8tHOsrCRGOuo=";
+    hash = "sha256-gZ68R84U4s63z1auQIO/id2gPf03qfNyp+6rg3CEV6g=";
   };
 
   nativeBuildInputs = with rustPlatform; [
