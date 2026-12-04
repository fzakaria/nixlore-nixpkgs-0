From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] aws-lc: 5.14.0 -> 5.15.0
Date: Fri, 04 Dec 2026 11:44:45 +0000
Message-ID: <597473.patch.8e2f73d8062f@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/8e2f73d8062f8b422578f41240b9eb5e34975a00
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114445.2KzQSf7tvp_VIom3xNGFwe3Wj3tk3XMZ5xdlyhzPJjw@z>

changelog: https://github.com/aws/aws-lc/releases/tag/v5.15.0
diff: https://github.com/aws/aws-lc/compare/v5.14.0...v5.15.0
(cherry picked from commit 4b12715596e2156bf32095d7e3d9fde80e98d610)
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index bf39785d9367..68308ab2af9b 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -49,7 +49,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.14.0";
+  version = "5.15.0";
 
   patches = [
     ./fix-dynamic-loading-test.patch
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MJuQJv9iRuktxUQaIB6GfFeKbV6tWx0DhbmjR47TnK0=";
+    hash = "sha256-cniDQSJJ+koznu57kQwgOD7ATCg65umNf56T8PinZIM=";
   };
 
   outputs = [
