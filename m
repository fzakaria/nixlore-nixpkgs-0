From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glm: 1.0.2 -> 1.0.3
Date: Sun, 31 May 2026 21:57:09 +0000
Message-ID: <526523.patch.61a8b26a0fd8@nixpkgs.nixlore.dev>
In-Reply-To: <526523@nixpkgs.nixlore.dev>
References: <526523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526523/commits/61a8b26a0fd841f4529c6dd58e2325f829cb9da5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/g-truc/glm/compare/1.0.2...1.0.3

Changelog: https://github.com/g-truc/glm/releases/tag/1.0.3
---
 pkgs/by-name/gl/glm/generic.nix | 1 +
 pkgs/by-name/gl/glm/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glm/generic.nix b/pkgs/by-name/gl/glm/generic.nix
index 376706d0028b..5f7cccee6697 100644
--- a/pkgs/by-name/gl/glm/generic.nix
+++ b/pkgs/by-name/gl/glm/generic.nix
@@ -55,6 +55,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    changelog = "https://github.com/g-truc/glm/releases/tag/${src.tag}";
     description = "OpenGL Mathematics library for C++";
     longDescription = ''
       OpenGL Mathematics (GLM) is a header only C++ mathematics library for
diff --git a/pkgs/by-name/gl/glm/package.nix b/pkgs/by-name/gl/glm/package.nix
index 298ad577aa2e..dd8d9779f7e3 100644
--- a/pkgs/by-name/gl/glm/package.nix
+++ b/pkgs/by-name/gl/glm/package.nix
@@ -9,7 +9,7 @@ callPackage ./generic.nix rec {
   src = fetchFromGitHub {
     owner = "g-truc";
     repo = "glm";
-    rev = version;
-    sha256 = "sha256-2xKv1nO+OdwA0r+I9OZ+OCL9dJFg/LJsQfIvIF76vc0=";
+    tag = version;
+    hash = "sha256-6WnVvFiTe1/OYj/oTGpCjZKNFurR9MxJ4zf0nDg0Alk=";
   };
 }
