From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mill: 1.3.1 -> 1.4.1
Date: Fri, 04 Dec 2026 05:50:22 +0000
Message-ID: <597355.patch.0cb68cfba293@nixpkgs.nixlore.dev>
In-Reply-To: <597355@nixpkgs.nixlore.dev>
References: <597355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597355/commits/0cb68cfba2936264e4dc546bf89cc89fdf06e28c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mill/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mill/package.nix b/pkgs/by-name/mi/mill/package.nix
index ba03ba38fd13..c670c2308237 100644
--- a/pkgs/by-name/mi/mill/package.nix
+++ b/pkgs/by-name/mi/mill/package.nix
@@ -24,15 +24,15 @@ let
   sources = {
     aarch64-darwin = {
       suffix = "native-mac-aarch64";
-      hash = "sha256-WvBjrpQIWnA1lswCuzkPjo+QHQQ9O7Vpz2bg2xzRSUM=";
+      hash = "sha256-l9XxJYC0gEyDgbi4WbaAZ8246bSkhyAI+XS1YmQAl2I=";
     };
     aarch64-linux = {
       suffix = "native-linux-aarch64";
-      hash = "sha256-/p9tDYqbks1JJqWy1tAGcGoE98hWZH23cSvospb46oo=";
+      hash = "sha256-PwaJAzW+SoiNg3zKLJPl52mZ+zEnLsu8VRt7YZV9sFI=";
     };
     x86_64-linux = {
       suffix = "native-linux-amd64";
-      hash = "sha256-+5Sqk4mAPwMwyAq+ZDC6hCc0bLQdvAZmQY1S984focQ=";
+      hash = "sha256-Kya1PhMeFIPhbie3e5riZxlT0r2vc2WnDCbCcmmSbW4=";
     };
   };
 
@@ -42,7 +42,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mill";
-  version = "1.3.1";
+  version = "1.4.1";
 
   __structuredAttrs = true;
   strictDeps = true;
