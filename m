From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] imagemagick: 7.1.2-35 -> 7.1.2-36
Date: Fri, 20 Nov 2026 05:33:45 +0000
Message-ID: <590740.patch.9b449c309211@nixpkgs.nixlore.dev>
In-Reply-To: <590740@nixpkgs.nixlore.dev>
References: <590740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590740/commits/9b449c309211f6d0ff7344e68bea1d3a6b0cb5b8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-35...7.1.2-36

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
(cherry picked from commit 96cc6807976ed01a8a29dc5ac3233d69ad6b7d73)
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 420c13d09bf3..d211765e4cb6 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -88,13 +88,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-35";
+  version = "7.1.2-36";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-L+yqK3APjISn6n61hliMlb0bEWZMNU5YcxOsJRDXVJw=";
+    hash = "sha256-yoyMyk6sDEF2Ee5Q60gZw6G7zKOr59ktE24wbg1KK4o=";
   };
 
   outputs = [
