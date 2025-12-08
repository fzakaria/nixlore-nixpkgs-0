From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpPackages.phpstan: 2.1.32 -> 2.1.33
Date: Mon, 08 Dec 2025 17:19:02 +0000
Message-ID: <469044.patch.c91220ecd152@nixpkgs.nixlore.dev>
In-Reply-To: <469044@nixpkgs.nixlore.dev>
References: <469044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469044/commits/c91220ecd1523e8cec02748ca6ca2d77cb2ffa8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/phpstan/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/php-packages/phpstan/default.nix b/pkgs/development/php-packages/phpstan/default.nix
index a509590a3a3e..1085749435d4 100644
--- a/pkgs/development/php-packages/phpstan/default.nix
+++ b/pkgs/development/php-packages/phpstan/default.nix
@@ -7,16 +7,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpstan";
-  version = "2.1.32";
+  version = "2.1.33";
 
   src = fetchFromGitHub {
     owner = "phpstan";
     repo = "phpstan-src";
     tag = finalAttrs.version;
-    hash = "sha256-fP+R22TN3I/Afn+N/6sqlYuN0GxTzPt3bSZjtFrkr1A=";
+    hash = "sha256-GjDJsX0LthZE2EZtTzH5rZKk+J7npbIiInI62N5Sxfo=";
   };
 
-  vendorHash = "sha256-OYPX3ofhe71zb02FSzbQMwCuw/iY4NKaRqYxZ65CCys=";
+  vendorHash = "sha256-oyZawM59zaHkkGd8+a/1lTHhmBzi+ky/d4Rt9D4CT1Q=";
   composerStrictValidation = false;
 
   doInstallCheck = true;
