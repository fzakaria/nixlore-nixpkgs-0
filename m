From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pitchfork: 2.23.0 -> 2.24.0
Date: Wed, 02 Sep 2026 13:38:21 +0000
Message-ID: <559151.patch.72f5cb10ae1c@nixpkgs.nixlore.dev>
In-Reply-To: <559151@nixpkgs.nixlore.dev>
References: <559151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559151/commits/72f5cb10ae1c40c33a631fdb4e5e021026a69271
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pitchfork/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pitchfork/package.nix b/pkgs/by-name/pi/pitchfork/package.nix
index a85640f5ebbd..3047529dea49 100644
--- a/pkgs/by-name/pi/pitchfork/package.nix
+++ b/pkgs/by-name/pi/pitchfork/package.nix
@@ -48,7 +48,7 @@ rustPlatform.buildRustPackage (
   in
   {
     pname = "pitchfork";
-    version = "2.23.0";
+    version = "2.24.0";
 
     __structuredAttrs = true;
 
@@ -56,10 +56,10 @@ rustPlatform.buildRustPackage (
       owner = "jdx";
       repo = "pitchfork";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-P3N4YquQPJ+xr/M6foK9r2EDKjOsslRVMU3aIsJr04U=";
+      hash = "sha256-T8VB47SdwIVSjoZLr5gxL7BXC1TVehicmTSjqUQRIGA=";
     };
 
-    cargoHash = "sha256-jNf0dTsZgS8CWBrGu+o1d11Nil9OgsLykxNkGxTd9aY=";
+    cargoHash = "sha256-01rGoLun4cfyBn5rPwTPd2iGDUlyBJV2e1/5Xbsfobc=";
 
     cargoDeps = rustPlatform.fetchCargoVendor {
       inherit (finalAttrs) pname src version;
