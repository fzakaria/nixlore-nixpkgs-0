From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] imagemagick: 7.1.2-34 -> 7.1.2-35
Date: Sat, 07 Nov 2026 14:47:31 +0000
Message-ID: <584522.patch.da17a2e4add3@nixpkgs.nixlore.dev>
In-Reply-To: <584522@nixpkgs.nixlore.dev>
References: <584522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584522/commits/da17a2e4add345706818a66e649dbfd5b9ebe380
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-34...7.1.2-35

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
(cherry picked from commit 8e57543477851e54353602fed5dcd28f5c44ecaa)
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 7dd546d6f4a6..420c13d09bf3 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -88,13 +88,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-34";
+  version = "7.1.2-35";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-H2tXlEsW2JbvJJpUxEkwbV3zRXjwtPBxpbvs2xdKNZY=";
+    hash = "sha256-L+yqK3APjISn6n61hliMlb0bEWZMNU5YcxOsJRDXVJw=";
   };
 
   outputs = [
