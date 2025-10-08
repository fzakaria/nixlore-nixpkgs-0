From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sshwifty: 0.4.0-beta-release -> 0.4.1-beta-release
Date: Wed, 08 Oct 2025 09:56:01 +0000
Message-ID: <449841.patch.0d0f896efc6c@nixpkgs.nixlore.dev>
In-Reply-To: <449841@nixpkgs.nixlore.dev>
References: <449841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449841/commits/0d0f896efc6c56f98fabcfc18dd6e651789dfe4e
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/ss/sshwifty/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
index 86774d108b4d..f7a9298884bf 100644
--- a/pkgs/by-name/ss/sshwifty/package.nix
+++ b/pkgs/by-name/ss/sshwifty/package.nix
@@ -10,20 +10,20 @@
 }:
 buildGo125Module (finalAttrs: {
   pname = "sshwifty";
-  version = "0.4.0-beta-release";
+  version = "0.4.1-beta-release";
 
   src = fetchFromGitHub {
     owner = "nirui";
     repo = "sshwifty";
     tag = finalAttrs.version;
-    hash = "sha256-7ZfS46+aflKIQ8S9T18JjCb7bY8mB6cJl/lgJi5Hukg=";
+    hash = "sha256-Kg5aE4lkzSedo+VJgdsfO5XTKupsPU2DhZNdNhEQ/Q4=";
   };
 
   sshwifty-ui = buildNpmPackage {
     pname = "sshwifty-ui";
     inherit (finalAttrs) version src;
 
-    npmDepsHash = "sha256-I96VixL21cF2kp9AK6q0ipjphjdWuSETKakbsprGek0=";
+    npmDepsHash = "sha256-vX3CtjwjzcxxIPYG6QXsPybyBRow1YdS9pHr961P1HA=";
 
     npmBuildScript = "generate";
 
@@ -39,7 +39,7 @@ buildGo125Module (finalAttrs: {
     cp -r ${finalAttrs.sshwifty-ui}/lib/node_modules/sshwifty-ui/* .
   '';
 
-  vendorHash = "sha256-kLKydjvZtFEY7vjqxK1cCwZSTbdqYWPRmxYSN0LYqsg=";
+  vendorHash = "sha256-/SLUC0xM195QfKgX9te8UP1bbzRbKF+Npyugi19JijY=";
 
   ldflags = [
     "-s"
