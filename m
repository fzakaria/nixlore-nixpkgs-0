From: "damszew" <damian.szewczyk111@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-bug: 0.11.0 -> 0.12.0
Date: Mon, 09 Nov 2026 07:32:41 +0000
Message-ID: <585296.patch.c069460255f7@nixpkgs.nixlore.dev>
In-Reply-To: <585296@nixpkgs.nixlore.dev>
References: <585296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585296/commits/c069460255f7e9c41839dee562fae3ab11ee3436
X-GitHub-Login: damszew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/git-bug/git-bug/releases/tag/v0.12.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gi/git-bug/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
index 6488329ca83b..fd339ac56822 100644
--- a/pkgs/by-name/gi/git-bug/package.nix
+++ b/pkgs/by-name/gi/git-bug/package.nix
@@ -16,7 +16,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "git-bug";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
     owner = "git-bug";
     repo = "git-bug";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-lyQy6P929SQcmXZ1GI+5MtXoYD0b0xr69X9/y+1xCUs=";
+    hash = "sha256-hSDCeoowjwMcacYj0hAsKedLpbrfvIzawfZx9MvXAZY=";
   };
 
   webui = stdenvNoCC.mkDerivation {
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
 
       sourceRoot = "${finalAttrs.src.name}/webui";
       fetcherVersion = 4;
-      hash = "sha256-CQC+VWv9HwEiDQlS7t03k8zkqQLMGG7sX8qL3boFlhQ=";
+      hash = "sha256-2pOmDj19c55/fYWns1uKxp0guVJ7yrGhc0h5ehaii+E=";
     };
 
     nativeBuildInputs = [
@@ -62,7 +62,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-TwAgpdlitF3O68wA+jyagifrLSRG7WCCZvJ1XJjP/pI=";
+  vendorHash = "sha256-5wvgJOph8vTohvfxskpoPK98LuQi9CzN7jDgDATC6Mg=";
 
   overrideModAttrs = _: {
     # prevent `go mod vendor` from finding Go stuff in webui's node_modules
