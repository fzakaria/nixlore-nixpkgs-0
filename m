From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rssguard: 5.2.5 -> 5.3.0
Date: Thu, 12 Nov 2026 21:34:44 +0000
Message-ID: <587385.patch.a3b3be6ee94c@nixpkgs.nixlore.dev>
In-Reply-To: <587385@nixpkgs.nixlore.dev>
References: <587385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587385/commits/a3b3be6ee94ca8f9838f09bc5b287f1b45dc9d01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rssguard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
index 6658ddb4e0c4..d76a50cf9a29 100644
--- a/pkgs/by-name/rs/rssguard/package.nix
+++ b/pkgs/by-name/rs/rssguard/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rssguard";
-  version = "5.2.5";
+  version = "5.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "martinrotter";
     repo = "rssguard";
     tag = finalAttrs.version;
-    hash = "sha256-Q1TRIBvFWrc2+TdlmsRCWkMM916VGbkXIWnQ6QREn/o=";
+    hash = "sha256-7ek0pISGqBfnhNjykJ6rdgmvlrP3SibjvDAQQ3TRbkg=";
     fetchSubmodules = true;
   };
 
@@ -107,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
         pname = "rssguard-article-extractor";
         inherit (finalAttrs) version src;
         modRoot = "resources/scripts/standalone/article-extractor";
-        vendorHash = "sha256-SUwNdHh9XAgX/2Jm0LK8kNjNZNu/1kRuk7/ew2WI3rg=";
+        vendorHash = "sha256-ZIiz6iOQ8twqMCLGTXB02mnraJ9ub1bn3otg5h6yQQM=";
       }).goModules;
     updateScript = nix-update-script { };
   };
