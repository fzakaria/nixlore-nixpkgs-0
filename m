From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] blender: 5.3.0 -> 5.3.1
Date: Thu, 05 Nov 2026 03:48:47 +0000
Message-ID: <583448.patch.95bfcc05032c@nixpkgs.nixlore.dev>
In-Reply-To: <583448@nixpkgs.nixlore.dev>
References: <583448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583448/commits/95bfcc05032c4a7c9957f7c501aeb3b53bd550ad
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://developer.blender.org/docs/release_notes/5.3/corrective_releases/#blender-531
---
 pkgs/by-name/bl/blender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index ac9e2a1a60b4..9e1900be0334 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -188,7 +188,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "blender";
-  version = "5.3.0";
+  version = "5.3.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -200,7 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = "v${finalAttrs.version}";
     forceFetchGit = true; # tarball downloads are behind anti-bot protection
     fetchLFS = true;
-    hash = "sha256-1EGWzQcr9dhApXm/tHWQ6mGO7Ehu2shHIGD7n2f/LEA=";
+    hash = "sha256-37JmUMN7UTOAbGas4btrMRYHBJJfb+dQrX+hHn1qxJE=";
   };
 
   patches = [
