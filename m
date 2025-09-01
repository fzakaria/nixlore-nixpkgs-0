From: "DoctorDalek1963" <dyson.dyson@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunsetr: 0.7.1 -> 0.8.0
Date: Mon, 01 Sep 2025 20:45:02 +0000
Message-ID: <439320.patch.e6a56d5ceb11@nixpkgs.nixlore.dev>
In-Reply-To: <439320@nixpkgs.nixlore.dev>
References: <439320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439320/commits/e6a56d5ceb11f61dbd8b41d7e36510f8cf723bf1
X-GitHub-Login: DoctorDalek1963
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunsetr/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
index ae610ed0663b..0061c0cf39d6 100644
--- a/pkgs/by-name/su/sunsetr/package.nix
+++ b/pkgs/by-name/su/sunsetr/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sunsetr";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "psi4j";
     repo = "sunsetr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XDa6kjhdEur8YDfQQNg+RpLRtfOeTklB6LwXJaPcG7c=";
+    hash = "sha256-TCG6jokt0lMiCGcltFtTTOKDgvOSW/bzNvgAk+opW28=";
   };
 
-  cargoHash = "sha256-Jsii8PkRIZgQ4yrQHZpK8bLhaW5jg6EKYw65rPRCtGQ=";
+  cargoHash = "sha256-PULjNh7AkwRIoZ8gQp9RB4JeurioKiZ2xjk939l7uOU=";
 
   checkFlags = [
     "--skip=config::tests::test_geo_toml_exists_before_config_creation"
@@ -28,6 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Automatic blue light filter for Hyprland, Niri, and everything Wayland";
     homepage = "https://github.com/psi4j/sunsetr";
     license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.DoctorDalek1963 ];
   };
 })
