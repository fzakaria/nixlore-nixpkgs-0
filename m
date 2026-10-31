From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cf-terraforming: 0.29.0 -> 0.30.0
Date: Sat, 31 Oct 2026 20:13:10 +0000
Message-ID: <581518.patch.e57c59ae1522@nixpkgs.nixlore.dev>
In-Reply-To: <581518@nixpkgs.nixlore.dev>
References: <581518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581518/commits/e57c59ae1522014da032a8f6418d07564f44b31a
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cloudflare/cf-terraforming/blob/v0.30.0/CHANGELOG.md

Upstream now requires Go 1.27.3, so build with buildGo127Module.

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/cf/cf-terraforming/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cf/cf-terraforming/package.nix b/pkgs/by-name/cf/cf-terraforming/package.nix
index c944e4ccab0e..f682cd33d9cf 100644
--- a/pkgs/by-name/cf/cf-terraforming/package.nix
+++ b/pkgs/by-name/cf/cf-terraforming/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   lib,
   cf-terraforming,
@@ -8,15 +8,15 @@
   stdenv,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "cf-terraforming";
-  version = "0.29.0";
+  version = "0.30.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "cf-terraforming";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-jq0xBmn+ZGYF6Yup/82wVYgtuIs9RcPHviGxj9JpTF0=";
+    sha256 = "sha256-ju/qOwwtBciEfBYZ9W82p2KUF0hoA1UKbt12QWhZ5PQ=";
   };
 
   vendorHash = "sha256-7/VRs7BEFLCx7sqIbOFA7b7tQwlpgzeWYUdgankHNCo=";
