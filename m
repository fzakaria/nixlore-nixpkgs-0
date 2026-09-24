From: "Anton Kesy" <antonkesy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fotema: build against ffmpeg_8
Date: Thu, 24 Sep 2026 10:49:16 +0000
Message-ID: <566476.patch.c1a061da5c62@nixpkgs.nixlore.dev>
In-Reply-To: <566476@nixpkgs.nixlore.dev>
References: <566476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566476/commits/c1a061da5c628f1f27e0c3a7a307ee45750b8da2
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anton Kesy <antonkesy@gmail.com>
---
 pkgs/by-name/fo/fotema/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fotema/package.nix b/pkgs/by-name/fo/fotema/package.nix
index 272bfd80ab1f..3c95b9c44a89 100644
--- a/pkgs/by-name/fo/fotema/package.nix
+++ b/pkgs/by-name/fo/fotema/package.nix
@@ -19,7 +19,7 @@
 
   libadwaita,
   openssl,
-  ffmpeg,
+  ffmpeg_8,
   onnxruntime,
   libshumate,
   opencv,
@@ -73,7 +73,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libadwaita
     openssl
-    ffmpeg
+    ffmpeg_8
     onnxruntime
     libshumate
     opencv
