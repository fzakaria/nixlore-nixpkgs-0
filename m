From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] gallery-dl: 1.30.2 -> 1.30.3
Date: Sat, 18 Oct 2025 11:14:44 +0000
Message-ID: <453195.patch.786ac764b729@nixpkgs.nixlore.dev>
In-Reply-To: <453195@nixpkgs.nixlore.dev>
References: <453195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453195/commits/786ac764b72932b26a16bdcca2a1c460a7c34986
X-GitHub-Login: jprudent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mikf/gallery-dl/releases/tag/v1.30.3
Diff: https://github.com/mikf/gallery-dl/compare/v1.30.2...v1.30.3
(cherry picked from commit 708c5ce2926e0d0fd890aff182b6f779755a164b)
---
 pkgs/by-name/ga/gallery-dl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
index cec4f1f40d3d..0087b7504d31 100644
--- a/pkgs/by-name/ga/gallery-dl/package.nix
+++ b/pkgs/by-name/ga/gallery-dl/package.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "gallery-dl";
-  version = "1.30.2";
+  version = "1.30.3";
 in
 python3Packages.buildPythonApplication {
   inherit pname version;
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication {
     owner = "mikf";
     repo = "gallery-dl";
     tag = "v${version}";
-    hash = "sha256-/z4ozgukl54/GdZbf3aF+JxPsp5Fh/2/JzsYHdDcT5c=";
+    hash = "sha256-zkyPn18ER6Xlyo4ITC8TDk9vVHubbyfJHKxQF4JodHY=";
   };
 
   build-system = [ python3Packages.setuptools ];
