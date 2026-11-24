From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.composer: 2.11.2 -> 2.11.3
Date: Tue, 24 Nov 2026 21:20:47 +0000
Message-ID: <592707.patch.265b2b9dfcd9@nixpkgs.nixlore.dev>
In-Reply-To: <592707@nixpkgs.nixlore.dev>
References: <592707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592707/commits/265b2b9dfcd9c4eb9787e2df9475a57dfa4f0deb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50c40ceef318b3b45dc6430393bca4487bba8826)
---
 pkgs/development/php-packages/composer/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/composer/default.nix b/pkgs/development/php-packages/composer/default.nix
index 91a369186edd..f25acef4bcb4 100644
--- a/pkgs/development/php-packages/composer/default.nix
+++ b/pkgs/development/php-packages/composer/default.nix
@@ -13,14 +13,14 @@
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "composer";
-  version = "2.11.2";
+  version = "2.11.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "composer";
     repo = "composer";
     tag = finalAttrs.version;
-    hash = "sha256-AWCzo2S69TnC8vmXbGWqh2df4l+S3ZRQqIRzI8Av+YM=";
+    hash = "sha256-BxDRFb4oMb7U+Ta3gVkCdcZSzvUTM3qYyUw4iJdA4ug=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ php.buildComposerProject2 (finalAttrs: {
     inherit (finalAttrs.passthru) pharHash;
   };
 
-  vendorHash = "sha256-CxgrNIiNgu5va+uB91BzwRkxGP3BddzZgbSs14FaYWU=";
+  vendorHash = "sha256-6749y4jWraTDYBijGWFwSDSPdejsnEoe6CFX9HrtavY=";
 
   postInstall = ''
     wrapProgram $out/bin/composer \
@@ -56,7 +56,7 @@ php.buildComposerProject2 (finalAttrs: {
   # use together with the version from this package to keep the
   # bootstrap phar file up-to-date together with the end user composer
   # package.
-  passthru.pharHash = "sha256-3RWMCv1B0V+sieG05HtdQpEf4xbDaHzV7ayYMZsl0Cg=";
+  passthru.pharHash = "sha256-BPiwA9pOOiRZBWWR+/69ArTcPlresVhha5DPVaZRE+w=";
 
   meta = {
     changelog = "https://github.com/composer/composer/releases/tag/${finalAttrs.version}";
