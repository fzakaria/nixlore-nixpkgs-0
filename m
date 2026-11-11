From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-lc: 5.13.0 -> 5.14.0
Date: Wed, 11 Nov 2026 13:23:03 +0000
Message-ID: <586718.patch.c1b061918d11@nixpkgs.nixlore.dev>
In-Reply-To: <586718@nixpkgs.nixlore.dev>
References: <586718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586718/commits/c1b061918d11ecc1571f672fccbd0a29b0dded88
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/aws/aws-lc/releases/tag/v5.14.0
diff: https://github.com/aws/aws-lc/compare/v5.13.0...v5.14.0
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 83709641f383..bf39785d9367 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.13.0";
+  version = "5.14.0";
 
   patches = [
     ./fix-dynamic-loading-test.patch
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O7wghkubdB9RoIOH9cKvpTqk1rU8y6LnH9hFdp+2ZVU=";
+    hash = "sha256-MJuQJv9iRuktxUQaIB6GfFeKbV6tWx0DhbmjR47TnK0=";
   };
 
   outputs = [
