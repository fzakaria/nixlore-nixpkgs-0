From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umami: 3.4.0 -> 3.4.1
Date: Fri, 23 Oct 2026 12:53:18 +0000
Message-ID: <577843.patch.9e98614c1048@nixpkgs.nixlore.dev>
In-Reply-To: <577843@nixpkgs.nixlore.dev>
References: <577843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577843/commits/9e98614c10486d07b75c8d25b62450aa786095ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/umami-software/umami/releases/tag/v3.4.1
(cherry picked from commit 46f3e7b19169cf1735a21f85d13af0e47c1cb3ae)
---
 pkgs/by-name/um/umami/package.nix  | 6 +++---
 pkgs/by-name/um/umami/sources.json | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/um/umami/package.nix b/pkgs/by-name/um/umami/package.nix
index 1531afeec469..f46c33a1ff30 100644
--- a/pkgs/by-name/um/umami/package.nix
+++ b/pkgs/by-name/um/umami/package.nix
@@ -88,7 +88,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "umami";
-  version = "3.4.0";
+  version = "3.4.1";
 
   nativeBuildInputs = [
     makeWrapper
@@ -101,7 +101,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "umami-software";
     repo = "umami";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-emGRw6BT8oyxY5Xm4C0us/qGYZWvkwrcQmLI1UxoidU=";
+    hash = "sha256-qPW4xZXNeYY6VxsU4pG0qqYKfpT56b9clVaGaY/X0Rk=";
   };
 
   postPatch = ''
@@ -130,7 +130,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-jzE8C+fssW6PVo/aoJU8ORrgiHpMALqE4WPrm7taIOc=";
+    hash = "sha256-cd0r/fVYdRY1FfsiC0sCMRiEfm6cY8yI+Y9JJ17XmyY=";
   };
 
   env.NODE_ENV = "production";
diff --git a/pkgs/by-name/um/umami/sources.json b/pkgs/by-name/um/umami/sources.json
index c4cb658d0304..331051fe7c21 100644
--- a/pkgs/by-name/um/umami/sources.json
+++ b/pkgs/by-name/um/umami/sources.json
@@ -1,7 +1,7 @@
 {
   "geocities": {
-    "rev": "1c80ae7ffeb0bad970fb6f3c9ed3f29c2ac8c0d2",
-    "date": "2026-09-26",
-    "hash": "sha256-f3NNF36r1EEkNvA/w93AH2n0ZZmcBTlR+qtx8t2dNlU="
+    "rev": "81f14c5454d1c798400e917d71e269946a27cb1a",
+    "date": "2026-10-22",
+    "hash": "sha256-tGs6kU4B7/cwLooqpzn00kzhte+Y2rFqdfoPksua5bg="
   }
 }
