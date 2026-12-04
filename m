From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpunit: 13.4.8 -> 13.5.1
Date: Fri, 04 Dec 2026 23:33:15 +0000
Message-ID: <597717.patch.40ed1bea5720@nixpkgs.nixlore.dev>
In-Reply-To: <597717@nixpkgs.nixlore.dev>
References: <597717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597717/commits/40ed1bea5720b389ba1a244acaedc312d8338cde
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpunit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/phpunit/package.nix b/pkgs/by-name/ph/phpunit/package.nix
index 5ad3d071b387..b1af935c0d1e 100644
--- a/pkgs/by-name/ph/phpunit/package.nix
+++ b/pkgs/by-name/ph/phpunit/package.nix
@@ -8,16 +8,16 @@
 
 php.buildComposerProject2 (finalAttrs: {
   pname = "phpunit";
-  version = "13.4.8";
+  version = "13.5.1";
 
   src = fetchFromGitHub {
     owner = "sebastianbergmann";
     repo = "phpunit";
     tag = finalAttrs.version;
-    hash = "sha256-qhJOUdDc9Ii5JIZaGhKsRTm2B2VjZ61BnKLhCm9opc4=";
+    hash = "sha256-Ehm8dl76b74kycG2CqhknNpfuv0jvcQs0Nca3B3ehzc=";
   };
 
-  vendorHash = "sha256-OOBodNl/uyO9fE2dPh9v/iHbI7E8qevStZ9wzKSVtlI=";
+  vendorHash = "sha256-QBFP8yYCyDM6fLo1q3/y7+IOy/tYIKSVVF+veOzsQhE=";
 
   passthru = {
     updateScript = nix-update-script { };
