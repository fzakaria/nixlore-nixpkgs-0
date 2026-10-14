From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: 7.1.2-33 -> 7.1.2-34
Date: Wed, 14 Oct 2026 22:02:44 +0000
Message-ID: <574170.patch.0eced5b3da3f@nixpkgs.nixlore.dev>
In-Reply-To: <574170@nixpkgs.nixlore.dev>
References: <574170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574170/commits/0eced5b3da3f3e4dc716d496cd43a6a3096a6d8f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-33...7.1.2-34

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 40b6d8dcbdc8..ae5f93029c3e 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -69,13 +69,13 @@ assert libraqmSupport -> freetypeSupport;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-33";
+  version = "7.1.2-34";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-8w52cP4oHOFOv+pWGbomRv4+4oCYhkHK/oIhmf58N8s=";
+    hash = "sha256-H2tXlEsW2JbvJJpUxEkwbV3zRXjwtPBxpbvs2xdKNZY=";
   };
 
   outputs = [
