From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] stalwart_0_16: 0.16.22 -> 0.16.23
Date: Wed, 23 Sep 2026 10:46:03 +0000
Message-ID: <566142.patch.2d7a50d7b18d@nixpkgs.nixlore.dev>
In-Reply-To: <566142@nixpkgs.nixlore.dev>
References: <566142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566142/commits/2d7a50d7b18dda3a38caa8b989d984677ab47df4
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 396ed215f62a..6d9ad308b841 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -51,7 +51,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "0.16.22";
+  version = "0.16.23";
 
   __structuredAttrs = true;
 
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GQprWpJ+/QyiZvshBL+TSDOhj+1RDIxMzVNN8OWCw1A=";
+    hash = "sha256-L6Z1MU/WSC5pOFbTi1hGOjlj5P93uAOHoo0lBOPFqSI=";
   };
 
-  cargoHash = "sha256-qgVCMnaUFLw+q7kTB8ZV0nNc58/9Dq7Q6CwdsMluRX8=";
+  cargoHash = "sha256-c0egLrYBiq+28Roqeq1L9QShtSHz+zJ3zisrm+Ekjdk=";
 
   env = {
     # https://docs.rs/openssl/latest/openssl/#manual
