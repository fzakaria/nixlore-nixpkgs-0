From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentofu: 1.12.6 -> 1.13.0
Date: Thu, 01 Oct 2026 08:18:25 +0000
Message-ID: <568931.patch.2873be789457@nixpkgs.nixlore.dev>
In-Reply-To: <568931@nixpkgs.nixlore.dev>
References: <568931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568931/commits/2873be789457676f4d60af60396254c11fc22f96
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/opentofu/opentofu/compare/v1.12.6...v1.13.0

Changelog: https://github.com/opentofu/opentofu/blob/v1.13.0/CHANGELOG.md
---
 pkgs/by-name/op/opentofu/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
index 2cc03132dc3d..ae5f5beab53d 100644
--- a/pkgs/by-name/op/opentofu/package.nix
+++ b/pkgs/by-name/op/opentofu/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   makeWrapper,
   runCommand,
@@ -14,18 +14,18 @@
 }:
 
 let
-  package = buildGoModule rec {
+  package = buildGo127Module rec {
     pname = "opentofu";
-    version = "1.12.6";
+    version = "1.13.0";
 
     src = fetchFromGitHub {
       owner = "opentofu";
       repo = "opentofu";
       tag = "v${version}";
-      hash = "sha256-gtbgfjnGrB1J+7smGpFGavP6r/IDrcd5MgI0hS5FzHw=";
+      hash = "sha256-GPnmjDX0OTlf7X+tYB/ii3FqoBaSXmUFjoMKPRvS+1I=";
     };
 
-    vendorHash = "sha256-70b/19/kquvOwjDeB8+WH6IwB4J0nBTjIw4+rfvqzkI=";
+    vendorHash = "sha256-NwHu+t6GFPCGMLt9PHdz+PMAzcrUBGXwmi5vvl2NsEw=";
     ldflags = [
       "-s"
       "-w"
