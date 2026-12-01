From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: 0.62.0 -> 0.63.0
Date: Tue, 01 Dec 2026 13:32:36 +0000
Message-ID: <596106.patch.61d0b445ac7d@nixpkgs.nixlore.dev>
In-Reply-To: <596106@nixpkgs.nixlore.dev>
References: <596106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596106/commits/61d0b445ac7d69fc25be1bad8048988a463c7854
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/vectordotdev/vector/releases/tag/v0.63.0
(cherry picked from commit 789e2800f2f965c0c1a048f5d3ef23c68b88385c)
---
 pkgs/by-name/ve/vector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index 0b195fb410e1..646adc50cae7 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -28,13 +28,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
-  version = "0.62.0";
+  version = "0.63.0";
 
   src = fetchFromGitHub {
     owner = "vectordotdev";
     repo = "vector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6036j5ZmzVQVwqxlyguGm3gU2SMvU5ufUe4ZXJZKupo=";
+    hash = "sha256-ZlfIWwRgPgHR8+55AVEF2k+BvO2DylUoWuFHMS+0q8c=";
   };
 
   cargoPatches = [
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./mongodb-metrics-system-ca.patch
   ];
 
-  cargoHash = "sha256-L5IFgM/xC3fIXylASYGSMUvAER67dRAyGQhZhuBgdkA=";
+  cargoHash = "sha256-sEnps6rqW5as6oxdTyId4mgYiJyerYRbuqQeOpJYN1I=";
 
   # cargo-auditable passes Vector's aws-config feature to vdev, which has no such feature.
   auditable = false;
