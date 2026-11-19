From: "Hugo Renard" <hugo.renard@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pigeons: 0.2.1 -> 0.2.4
Date: Thu, 19 Nov 2026 18:07:31 +0000
Message-ID: <590543.patch.a5d6d6b6bc17@nixpkgs.nixlore.dev>
In-Reply-To: <590543@nixpkgs.nixlore.dev>
References: <590543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590543/commits/a5d6d6b6bc17489db3b3bef993e67ae1d0e7ff79
X-GitHub-Login: hrenard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pigeons/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pigeons/package.nix b/pkgs/by-name/pi/pigeons/package.nix
index cf8c08e02291..3aba90891cbc 100644
--- a/pkgs/by-name/pi/pigeons/package.nix
+++ b/pkgs/by-name/pi/pigeons/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pigeons";
-  version = "0.2.1";
+  version = "0.2.4";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "n0-computer";
     repo = "pigeons";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dig5bYAxPPOM8YFR0IE9LCQqP/tF7J5FkPlWE9Zx4DA=";
+    hash = "sha256-b5K1K9+aax+pOYMBHA6R9P6wv96Ca4TKePO9cnUPBgw=";
   };
 
-  cargoHash = "sha256-0fYPpP/pFtlG3Ws+nI1PWOcv1jbVQ1bERL439dCFDgA=";
+  cargoHash = "sha256-Xrt3+JPJFoNWgAPkf8qvy0CH+3hCnWyqrwd7Pk8kNCI=";
+
+  preCheck = ''
+    export HOME="$NIX_BUILD_TOP"
+  '';
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [
