From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-mic: 2.2.9 -> 2.2.10
Date: Tue, 13 Oct 2026 08:26:00 +0000
Message-ID: <573524.patch.dd3273b81f20@nixpkgs.nixlore.dev>
In-Reply-To: <573524@nixpkgs.nixlore.dev>
References: <573524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573524/commits/dd3273b81f201c180be56e266421096370369e14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 217bab018299f2fa06d0acff5c12f27ea589cf92)
---
 pkgs/by-name/an/android-mic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/android-mic/package.nix b/pkgs/by-name/an/android-mic/package.nix
index 87c6a1714f7e..d079a15a2413 100644
--- a/pkgs/by-name/an/android-mic/package.nix
+++ b/pkgs/by-name/an/android-mic/package.nix
@@ -24,13 +24,13 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "android-mic";
-  version = "2.2.9";
+  version = "2.2.10";
 
   src = fetchFromGitHub {
     owner = "teamclouday";
     repo = "AndroidMic";
     tag = finalAttrs.version;
-    hash = "sha256-YhkHK795WeRaGUIaBNWNAkaL836muFRZAZRmP0FEC6g=";
+    hash = "sha256-cJIA3JMh0pHf3zUDfPK4tqv5fIuNoPdUbEsrEnIepP8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/RustApp";
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --replace-fail '`git rev-parse --short HEAD`' '"${finalAttrs.version}"'
   '';
 
-  cargoHash = "sha256-Ar7kdIXl/2H3c83x7uw977PwShYqV4e2O9HXEeiZeAM=";
+  cargoHash = "sha256-tsgRqVVR2P8PTgb04CHj2dVDdMa7sFTqPptOAgzxl2g=";
 
   __structuredAttrs = true;
   strictDeps = true;
