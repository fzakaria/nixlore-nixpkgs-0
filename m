From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dux-calendar: 2.0.0 -> 2.1.0
Date: Wed, 04 Nov 2026 08:24:52 +0000
Message-ID: <583093.patch.bae6edd7e259@nixpkgs.nixlore.dev>
In-Reply-To: <583093@nixpkgs.nixlore.dev>
References: <583093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583093/commits/bae6edd7e259b0944fb10c86f3166db61f8fda8f
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-calendar/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index 7fb8c6619e7f..2b51a26dda85 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  buildGo127Module,
+  buildGoLatestModule,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   stdenv,
 }:
 
-buildGo127Module (finalAttrs: {
+buildGoLatestModule (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.0.0";
+  version = "2.1.0";
 
   __structuredAttrs = true;
 
@@ -18,12 +18,12 @@ buildGo127Module (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-a+9wcGGdyTfffUXO/bHfxll8uQfTQ97LeNZuz9kXFNk=";
+    hash = "sha256-g7Nb3Gtz0BW3ZtACd3Y7DAC6wKF3nKaQk1raCDs+EAE=";
   };
 
   modRoot = "core";
 
-  vendorHash = "sha256-fsrxRMdOG+XfAHBnnhtOsP/8tRl7vyHhT9mPUiozqQ8=";
+  vendorHash = "sha256-JT6mHK52mIJh4lzVWYVpqNY2S2oeinSWBIKaI3TiY34=";
 
   subPackages = [ "cmd/dcal" ];
 
