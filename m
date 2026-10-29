From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zvm: 0.9.1 -> 0.9.4
Date: Thu, 29 Oct 2026 23:01:51 +0000
Message-ID: <580717.patch.3155c623c7db@nixpkgs.nixlore.dev>
In-Reply-To: <580717@nixpkgs.nixlore.dev>
References: <580717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580717/commits/3155c623c7db662d6f161f219fb192f5b070e5cb
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tristanisham/zvm/releases/tag/v0.9.4

Upstream now requires Go >= 1.27.3, so switch to buildGo127Module.
---
 pkgs/by-name/zv/zvm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/zv/zvm/package.nix b/pkgs/by-name/zv/zvm/package.nix
index 0551f3a234be..d3ac8a5db6df 100644
--- a/pkgs/by-name/zv/zvm/package.nix
+++ b/pkgs/by-name/zv/zvm/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
@@ -8,9 +8,9 @@
   nix-update-script,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "zvm";
-  version = "0.9.1";
+  version = "0.9.4";
 
   __structuredAttrs = true;
 
@@ -23,10 +23,10 @@ buildGoModule (finalAttrs: {
     owner = "tristanisham";
     repo = "zvm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J6LDlXkTAdHvtQZimVJ3EPgAzSCvSnVSy+eZe3OwhPg=";
+    hash = "sha256-cv9O9fUiYNYvSqH8RXcBXEhErK9lObqzHK9QBERJV7Y=";
   };
 
-  vendorHash = "sha256-ouRaZ/mrB84e0T2aGJwYPsLoB3a1/kk7WS5rlKBfImU=";
+  vendorHash = "sha256-YIhYRq55WWcXz50DDRgMzzXNKbA16vlfKqlrgziD1qA=";
 
   ldflags = [
     "-s"
