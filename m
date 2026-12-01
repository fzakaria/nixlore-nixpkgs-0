From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: 3.100.0 -> 3.101.0
Date: Tue, 01 Dec 2026 15:01:44 +0000
Message-ID: <596138.patch.8921f0f03979@nixpkgs.nixlore.dev>
In-Reply-To: <596138@nixpkgs.nixlore.dev>
References: <596138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596138/commits/8921f0f03979078e40b9894b80e58426bfe78b72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit baad4e34de718ab9630d45ed4623afed2b566077)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index c30ec30c55e4..26fe9667a813 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -13,13 +13,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "ghostfolio";
-  version = "3.100.0";
+  version = "3.101.0";
 
   src = fetchFromGitHub {
     owner = "ghostfolio";
     repo = "ghostfolio";
     tag = finalAttrs.version;
-    hash = "sha256-QmjganNelRxqu1R1E47NdLDXh59EkAsjk6Ip5blla4k=";
+    hash = "sha256-r+nPg7DnSpvbjYKZC66q8oSeuJlAQXwldsOlu/1WmF8=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildNpmPackage (finalAttrs: {
     '';
   };
 
-  npmDepsHash = "sha256-uSWdPSNE3/vnJZD8Yav5rOP1kzCo6gfbOHT5onS0SWU=";
+  npmDepsHash = "sha256-7E2Tyqts2lIASqO2FcnJLUpQZqCb7Ywx3oO2mmwhgbI=";
 
   postPatch = ''
     substituteInPlace replace.build.mjs \
