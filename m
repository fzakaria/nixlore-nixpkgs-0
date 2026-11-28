From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nh: 4.5.0 -> 4.5.1
Date: Sat, 28 Nov 2026 22:48:56 +0000
Message-ID: <594765.patch.837e4660fc5c@nixpkgs.nixlore.dev>
In-Reply-To: <594765@nixpkgs.nixlore.dev>
References: <594765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594765/commits/837e4660fc5c7bcf7faa8120143cbb6eea24eae2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I0f1d68692980b638a279b2c8c2be10ad6a6a6964
(cherry picked from commit 025bc2e53e542fdaef1c7ae608cd2445fc8d2063)
---
 pkgs/by-name/nh/nh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index a9d7c304ef8d..f8de20c9ec96 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -15,13 +15,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nh";
-  version = "4.5.0";
+  version = "4.5.1";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "nh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MZk0y+/pHzZahqL162aLfTaHaeNVa4rONRyRFnPPsGs=";
+    hash = "sha256-OMbnPuFzKXbkzn4mHXH+ILLHcmerzMC0dKeG4cxbtlE=";
   };
 
   __structuredAttrs = true;
@@ -115,7 +115,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       rm $out/bin/xtask
     '';
 
-  cargoHash = "sha256-JizcNyPwbJLRSkLNqNesR29aaWNOJbURo83o6aIEt2w=";
+  cargoHash = "sha256-JSPuhEEFRVvnCG+Zb35BIb7ANB9z/H3KhdNky7Roc5Q=";
 
   passthru.updateScript = nix-update-script { };
 
