From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagemagick: 7.1.2-32 -> 7.1.2-33
Date: Sun, 11 Oct 2026 03:56:43 +0000
Message-ID: <572682.patch.7a03d8c3e39f@nixpkgs.nixlore.dev>
In-Reply-To: <572682@nixpkgs.nixlore.dev>
References: <572682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572682/commits/7a03d8c3e39f3b3e8ac51164e57efbb6cc8a01cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-32...7.1.2-33

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
(cherry picked from commit 5c14711ff6415d935404c65bb71b91269271c9e6)
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 7df382f27ad7..144000db9e55 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -88,13 +88,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-32";
+  version = "7.1.2-33";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-/8U47oVkzU6VeYec6ZND+wAAJonsmwlcgeBvQ+M7hk8=";
+    hash = "sha256-8w52cP4oHOFOv+pWGbomRv4+4oCYhkHK/oIhmf58N8s=";
   };
 
   outputs = [
