From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpunit: 13.4.6 -> 13.4.8
Date: Wed, 25 Nov 2026 04:09:48 +0000
Message-ID: <592809.patch.9eae08e8951d@nixpkgs.nixlore.dev>
In-Reply-To: <592809@nixpkgs.nixlore.dev>
References: <592809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592809/commits/9eae08e8951ddf2ca4c3adb97f5c0e7bf268fd09
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index ae0469c5c9fa..5ad3d071b387 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "13.4.6";
+  version = "13.4.8";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-m+lAdrfqvHP6TmOU3cBjLAOtnTEoK2SJHb+8N7aYtb8=";
+    hash = "sha256-qhJOUdDc9Ii5JIZaGhKsRTm2B2VjZ61BnKLhCm9opc4=";
   };
 
-  vendorHash = "sha256-eU4LeTi/bP1/U+1s6hYzvLNQi5DC7wU7q48tvwy3Z5w=";
+  vendorHash = "sha256-OOBodNl/uyO9fE2dPh9v/iHbI7E8qevStZ9wzKSVtlI=";
 
   passthru = {
     updateScript = nix-update-script { };
