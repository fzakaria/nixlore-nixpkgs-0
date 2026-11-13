From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages.rtl8189es: 2025-09-26 -> 2026-11-03
Date: Fri, 13 Nov 2026 18:21:03 +0000
Message-ID: <587792.patch.070723cda6ec@nixpkgs.nixlore.dev>
In-Reply-To: <587792@nixpkgs.nixlore.dev>
References: <587792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587792/commits/070723cda6ec61cb26ad9a0e4693282d0c1bdcfe
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compatibility with linux 6.12
---
 pkgs/os-specific/linux/rtl8189es/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8189es/default.nix b/pkgs/os-specific/linux/rtl8189es/default.nix
index 72e537935696..5ac4db1d513f 100644
--- a/pkgs/os-specific/linux/rtl8189es/default.nix
+++ b/pkgs/os-specific/linux/rtl8189es/default.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation rec {
   name = "${pname}-${version}-${kernel.version}";
   pname = "rtl8189es";
-  version = "2025-09-26";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "jwrdegoede";
     repo = "rtl8189ES_linux";
-    rev = "0a5d04114fac3c9f48a343cb905fbb6a3f9f5df5";
-    hash = "sha256-cGPjA5Az0EEbPGG0KfgAqdhbLj54BxoIohWmcR10vPI=";
+    rev = "81e7b8939cf2b4ba0a80da6786055ba0dc740362";
+    hash = "sha256-bNZXeXPS3M7inWEGz3OuIt/6hTMvoqSpQob5cHhj0Xw=";
   };
 
   nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
