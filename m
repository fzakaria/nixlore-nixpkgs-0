From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] onlyoffice-desktopeditors: 9.1.0 -> 9.4.0
Date: Sun, 31 May 2026 12:05:30 +0000
Message-ID: <526315.patch.c9e9fae412d7@nixpkgs.nixlore.dev>
In-Reply-To: <526315@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315/commits/c9e9fae412d76a8ddf7e83cc754a7ee40bd7c0cb
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/ONLYOFFICE/DesktopEditors/blob/master/CHANGELOG.md#940
Diff:
https://github.com/ONLYOFFICE/DesktopEditors/compare/v9.1.0...v9.4.0
---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 482374cbdd0d..e6dff5b8264e 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -28,6 +28,7 @@
   libdrm,
   makeWrapper,
   libgbm,
+  libGL,
   noto-fonts-cjk-sans,
   nspr,
   nss,
@@ -78,11 +79,11 @@ let
 
   derivation = stdenv.mkDerivation rec {
     pname = "onlyoffice-desktopeditors";
-    version = "9.1.0";
+    version = "9.4.0";
     minor = null;
     src = fetchurl {
       url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-D36E7hYCTJ9Lw9XnB8nxMGMJDJRhM+K+bviuM9uuzhk=";
+      hash = "sha256-QnFDToG+QrFVn9mJ0kv21BNILyeNxqXjKCAqT8Ghhkk=";
     };
 
     nativeBuildInputs = [
@@ -180,6 +181,7 @@ buildFHSEnv {
     curl
     derivation
     noto-fonts-cjk-sans
+    libGL
   ];
 
   runScript = "/bin/onlyoffice-desktopeditors";
