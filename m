From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmatrix: 0.3.3 -> 0.4.0
Date: Fri, 16 Oct 2026 06:39:02 +0000
Message-ID: <574728.patch.10af452da560@nixpkgs.nixlore.dev>
In-Reply-To: <574728@nixpkgs.nixlore.dev>
References: <574728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574728/commits/10af452da5606cdcfa7a7abee69ce5b32967edcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rm/rmatrix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmatrix/package.nix b/pkgs/by-name/rm/rmatrix/package.nix
index d5602e9c3cbc..0ba18cf03457 100644
--- a/pkgs/by-name/rm/rmatrix/package.nix
+++ b/pkgs/by-name/rm/rmatrix/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rmatrix";
-  version = "0.3.3";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
@@ -14,10 +14,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Tripstack-Corp";
     repo = "rmatrix";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sViNj7paMY/3x9u6dKHKf+XQRgv+EYsYsooZSTAwrA4=";
+    hash = "sha256-l1sL2uiLsXj9FXNIXJFUMd9WKHrTNBJvOsuaZSRL84A=";
   };
 
-  cargoHash = "sha256-em16fNb4BZeTsZuaT5Bu/u2cc75iSjOcSDYU0qazefM=";
+  cargoHash = "sha256-IuV1/DdowSGoxzXUHyR3DLwmvRdGidrZPfTketjxLz8=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
