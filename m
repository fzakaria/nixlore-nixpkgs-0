From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigeons: 0.2.4 -> 0.2.5
Date: Sat, 05 Dec 2026 11:42:42 +0000
Message-ID: <597900.patch.78a58e387085@nixpkgs.nixlore.dev>
In-Reply-To: <597900@nixpkgs.nixlore.dev>
References: <597900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597900/commits/78a58e3870850e0b37c50411e45e63e4b19d320d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigeons/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
index 3aba90891cbc..de2f1cab51ec 100644
--- a/pkgs/by-name/pi/pigeons/package.nix
+++ b/pkgs/by-name/pi/pigeons/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pigeons";
-  version = "0.2.4";
+  version = "0.2.5";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "n0-computer";
     repo = "pigeons";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b5K1K9+aax+pOYMBHA6R9P6wv96Ca4TKePO9cnUPBgw=";
+    hash = "sha256-+BMW80hcf3a2PYHyP3OZ9TynMkd5688xS1b6wPZQS5Q=";
   };
 
-  cargoHash = "sha256-Xrt3+JPJFoNWgAPkf8qvy0CH+3hCnWyqrwd7Pk8kNCI=";
+  cargoHash = "sha256-nfyKaeR4qdksNjs6lkP+5oA+pswzFwONrXCMkzUYIK8=";
 
   preCheck = ''
     export HOME="$NIX_BUILD_TOP"
