From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] victorialogs: build with go 1.25
Date: Sat, 29 Nov 2025 16:16:04 +0000
Message-ID: <466303.patch.02eb687a74b5@nixpkgs.nixlore.dev>
In-Reply-To: <466303@nixpkgs.nixlore.dev>
References: <466303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466303/commits/02eb687a74b58ab607e083c50ac7c1c97f325838
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: go 1.25 is default on newer branches and does not need an explicit buildGo125Module
Fixes: https://github.com/NixOS/nixpkgs/issues/466261
---
 pkgs/by-name/vi/victorialogs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
index 3a0d63f22213..f6f9d2934276 100644
--- a/pkgs/by-name/vi/victorialogs/package.nix
+++ b/pkgs/by-name/vi/victorialogs/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo125Module,
   fetchFromGitHub,
   nix-update-script,
   nixosTests,
@@ -8,7 +8,7 @@
   withVlAgent ? false,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo125Module (finalAttrs: {
   pname = "VictoriaLogs";
   version = "1.38.0";
 
