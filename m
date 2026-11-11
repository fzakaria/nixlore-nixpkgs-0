From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sandbox-runtime: 0.0.81 -> 0.0.82
Date: Wed, 11 Nov 2026 09:50:09 +0000
Message-ID: <586651.patch.8b09c5b44076@nixpkgs.nixlore.dev>
In-Reply-To: <586651@nixpkgs.nixlore.dev>
References: <586651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586651/commits/8b09c5b440760166322697f0bffaaddc2be0992b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sandbox-runtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
index c96d6df60cab..f0ccb9f9cbc4 100644
--- a/pkgs/by-name/sa/sandbox-runtime/package.nix
+++ b/pkgs/by-name/sa/sandbox-runtime/package.nix
@@ -17,7 +17,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "sandbox-runtime";
-  version = "0.0.81";
+  version = "0.0.82";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,10 +26,10 @@ buildNpmPackage (finalAttrs: {
     owner = "anthropics";
     repo = "sandbox-runtime";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mnxo49ng4fY0YantniE9xQm2qU37xZLBepNsmKH0wJA=";
+    hash = "sha256-E7iU0SLOwDu8sOqCqKrDHxWx3lcEguUe4f7pFNj/Zmw=";
   };
 
-  npmDepsHash = "sha256-kS6eY5171yLv2Rxcy/65Mf3hGE8w/53cFAiISSfWbks=";
+  npmDepsHash = "sha256-LRtrkFpOFfpZ28fNYZtfgeJbkBlRjAAy8yG9e1hV+BU=";
 
   postFixup =
     let
