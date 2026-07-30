From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird: 0.75.1 -> 0.76.0
Date: Thu, 30 Jul 2026 07:30:43 +0000
Message-ID: <547330.patch.28fc61251e7a@nixpkgs.nixlore.dev>
In-Reply-To: <547330@nixpkgs.nixlore.dev>
References: <547330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547330/commits/28fc61251e7a44a2575a4a3a0fa480fc117ccb5c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/netbirdio/netbird/compare/v0.75.1...v0.76.0

Changelog: https://github.com/netbirdio/netbird/releases/tag/v0.76.0
---
 pkgs/by-name/ne/netbird/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 32eda7f56b32..a5655cd8e5b9 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -73,13 +73,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "netbird-${componentName}";
-  version = "0.75.1";
+  version = "0.76.0";
 
   src = fetchFromGitHub {
     owner = "netbirdio";
     repo = "netbird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QRCP/P0wDD0y3p+WqUHRhj2mtrEPgwSK6dVD2zKNBlo=";
+    hash = "sha256-gICLAHmsn5Ylrm4tGaOQNr9ieuaSf3jt2KLDFrd08c0=";
   };
 
   overrideModAttrs = final: prev: {
@@ -132,6 +132,8 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ component.module ];
 
+  tags = [ "production" ];
+
   ldflags = [
     "-s"
     "-w"
