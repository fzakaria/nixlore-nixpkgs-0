From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer: 2.9.7 -> 2.9.8, fix CVE-2026-45793
Date: Thu, 14 May 2026 16:42:43 +0000
Message-ID: <520146.patch.8f7e8171915b@nixpkgs.nixlore.dev>
In-Reply-To: <520146@nixpkgs.nixlore.dev>
References: <520146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520146/commits/8f7e8171915b60fc55531651d271c29d477708ed
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of https://github.com/NixOS/nixpkgs/pull/519875
ChangeLog: https://github.com/composer/composer/releases/tag/2.9.8
---
 pkgs/development/php-packages/composer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 0c435d0197ea..4d7047ad365c 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -23,7 +23,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "composer";
-  version = "2.9.7";
+  version = "2.9.8";
 
   # Hash used by ../../../build-support/php/pkgs/composer-phar.nix to
   # use together with the version from this package to keep the
@@ -40,7 +40,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "composer";
     repo = "composer";
     tag = finalAttrs.version;
-    hash = "sha256-cmz5YaxfykkUlF7Ai0Yu8L6sfNePmx3v24g6131+/RM=";
+    hash = "sha256-g9r6l0qjpAxVw0q3wbrUstnq2lISMSLgr13FsjcnHDQ=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
@@ -94,7 +94,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash = "sha256-Ijw84Nn+GBuZr9++tMV5898pOVlZtMSn3snycTLIiks=";
+    outputHash = "sha256-IiSDQ5sWlO0BCb2d8cOeiIPrURLN+zhidfSl6fvDXSg=";
   };
 
   installPhase = ''
