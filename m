From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] dux-files: 2.1.1 -> 2.1.2
Date: Sun, 08 Nov 2026 18:45:18 +0000
Message-ID: <585044.patch.4f590d2b40b4@nixpkgs.nixlore.dev>
In-Reply-To: <585044@nixpkgs.nixlore.dev>
References: <585044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585044/commits/4f590d2b40b44a9f73914a83cfef308277ef11f1
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-files/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/du/dux-files/package.nix b/pkgs/by-name/du/dux-files/package.nix
index f1354cf719fc..73974c00c789 100644
--- a/pkgs/by-name/du/dux-files/package.nix
+++ b/pkgs/by-name/du/dux-files/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoLatestModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
@@ -12,10 +12,9 @@
   quickshell,
 }:
 
-# Upstream requires Go 1.27, while the default buildGoModule still uses Go 1.26.
-buildGoLatestModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "dux-files";
-  version = "2.1.1";
+  version = "2.1.2";
 
   __structuredAttrs = true;
 
@@ -24,7 +23,7 @@ buildGoLatestModule (finalAttrs: {
     repo = "dux-files";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-/0i4flJJ6xBxuEOTCeQy3PZlG2CLYBnqHUMZynFGI6M=";
+    hash = "sha256-Y1zO6wuqDgP9oUF35F81MruOfCYX1em8veYtV20+5d8=";
   };
 
   modRoot = "core";
