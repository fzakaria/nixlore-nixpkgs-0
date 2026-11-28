From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gopodder: 1.4.3 -> 1.4.4
Date: Sat, 28 Nov 2026 19:31:24 +0000
Message-ID: <594682.patch.607035327cca@nixpkgs.nixlore.dev>
In-Reply-To: <594682@nixpkgs.nixlore.dev>
References: <594682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594682/commits/607035327ccad46706f71fb81a75405eb00606ac
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cbrgm/gopodder/compare/v1.4.3...v1.4.4

Changelog: https://github.com/cbrgm/gopodder/releases/tag/v1.4.4
---
 pkgs/by-name/go/gopodder/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index ac415d9ba38c..7640ecf353e0 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -1,24 +1,24 @@
 {
   lib,
-  buildGo127Module,
+  buildGoModule,
   fetchFromGitHub,
   nix-update-script,
   versionCheckHook,
 }:
-# Temporary until buildGoModule updates to 1.27
-buildGo127Module (finalAttrs: {
+
+buildGoModule (finalAttrs: {
   pname = "gopodder";
-  version = "1.4.3";
+  version = "1.4.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bOxLXvT9vb0aOFHZuBEse2KwSRw03dg2QguTudODDas=";
+    hash = "sha256-Yu9cbUoorRUnerUKH6ShYMw2RAXdluucJk8uyWIx2FA=";
   };
 
-  vendorHash = "sha256-KMDgJHAjvYr2P991jGYx9gNIx2GU3d7eYhO/RlvYGZI=";
+  vendorHash = "sha256-3hhXSwnS+NaonupkVuCy9uVUTnYBEXHpinWnYNF0UxI=";
 
   dontPatchELF = true;
 
