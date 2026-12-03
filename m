From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] naabu: 2.7.0 -> 2.8.0
Date: Thu, 03 Dec 2026 08:13:03 +0000
Message-ID: <596965.patch.080179bdc994@nixpkgs.nixlore.dev>
In-Reply-To: <596965@nixpkgs.nixlore.dev>
References: <596965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596965/commits/080179bdc994ddf752ddf9fb7502ed9124c6c240
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/projectdiscovery/naabu/compare/v2.7.0...v2.8.0

Changelog: https://github.com/projectdiscovery/naabu/releases/tag/v2.8.0
---
 pkgs/by-name/na/naabu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/naabu/package.nix b/pkgs/by-name/na/naabu/package.nix
index 675d970359b5..5b6d6e16bb3f 100644
--- a/pkgs/by-name/na/naabu/package.nix
+++ b/pkgs/by-name/na/naabu/package.nix
@@ -9,7 +9,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "naabu";
-  version = "2.7.0";
+  version = "2.8.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ buildGoModule (finalAttrs: {
     owner = "projectdiscovery";
     repo = "naabu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Xd1mFbEogXboTIj3cLj+BM97hZNgWd1sUoWPZHSpp3Q=";
+    hash = "sha256-BAfO77rb6ZfQToROFUXJhswr8Dc3IGoNEKhn8Guviw4=";
   };
 
-  vendorHash = "sha256-lvwzNzGoN92TF+6pPfstszXV+GyhteQK3SHR5YMtCmA=";
+  vendorHash = "sha256-6+sc50iJ+ym0b5otiAXPvAORrD5RPztmY13+7dsq7uU=";
 
   buildInputs = [ libpcap ];
 
