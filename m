From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jay: 1.11.1 -> 1.12.0
Date: Mon, 16 Mar 2026 14:14:48 +0000
Message-ID: <500411.patch.773a1f0bf399@nixpkgs.nixlore.dev>
In-Reply-To: <500411@nixpkgs.nixlore.dev>
References: <500411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500411/commits/773a1f0bf399df948a6f552328ffd45dc245f7c8
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/mahkoh/jay/releases/tag/v1.12.0
---
 pkgs/by-name/ja/jay/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
index 3a889d873aaf..3c5c823d5eaa 100644
--- a/pkgs/by-name/ja/jay/package.nix
+++ b/pkgs/by-name/ja/jay/package.nix
@@ -10,7 +10,6 @@
   libgbm,
   pango,
   udev,
-  shaderc,
   libglvnd,
   vulkan-loader,
   autoPatchelfHook,
@@ -20,18 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jay";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "mahkoh";
     repo = "jay";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-mm2bXxl9TaKwmeCwFz3IKznqjsfY8RKEVU/RK4zd63U=";
+    sha256 = "sha256-JOt3xEONGDmLovk72hX0d3De01zTd51d2/J4HziBE9I=";
   };
 
-  cargoHash = "sha256-T7053eAH3IqkAxNZpYHdC6Z7JZtArrOqGMjoIccjemI=";
-
-  env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
+  cargoHash = "sha256-wK9v3YwP067etFAu6Ca9Sts+QrD4uL48chbL6tZKFkk=";
 
   nativeBuildInputs = [
     autoPatchelfHook
@@ -46,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pango
     udev
     libinput
-    shaderc
   ];
 
   runtimeDependencies = [
