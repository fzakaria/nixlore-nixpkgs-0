From: "GinnyGlider" <146524851+GinnyGlider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated the Internet-Draft link and package description.
Date: Wed, 30 Jul 2025 21:30:22 +0000
Message-ID: <429683.patch.a4d14f8f4bd2@nixpkgs.nixlore.dev>
In-Reply-To: <429683@nixpkgs.nixlore.dev>
References: <429683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429683/commits/a4d14f8f4bd2f5be2773ff7405e65fda2c12444d
X-GitHub-Login: GinnyGlider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current link leads to a 404:
http://www.ietf.org/id/draft-alakuijala-brotli
-
New replacement link [source]:
https://github.com/google/brotli?tab=readme-ov-file#introduction
-
Correction of the official name [source]:
https://www.ietf.org/participate/ids/
-
Reasoning of slight description change:
The original is accurate, but felt a bit dry.
Even the official, Brotli's GitHub repository
“About” section: “Brotli compression format”
felt lacking in its short description.
---
 pkgs/by-name/br/brotli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brotli/package.nix b/pkgs/by-name/br/brotli/package.nix
index ec7ea22ddaa4..4c681fd2dcc8 100644
--- a/pkgs/by-name/br/brotli/package.nix
+++ b/pkgs/by-name/br/brotli/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     homepage = "https://github.com/google/brotli";
-    description = "Generic-purpose lossless compression algorithm and tool";
+    description = "General-purpose lossless compression library with CLI";
     longDescription = ''
       Brotli is a generic-purpose lossless compression algorithm that
       compresses data using a combination of a modern variant of the LZ77
@@ -68,8 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
       deflate but offers more dense compression.
 
       The specification of the Brotli Compressed Data Format is defined
-      in the following internet draft:
-      http://www.ietf.org/id/draft-alakuijala-brotli
+      in the following Internet-Draft:
+      https://datatracker.ietf.org/doc/html/rfc7932
     '';
     license = licenses.mit;
     maintainers = with maintainers; [ freezeboy ];
