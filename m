From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gocron: 0.13.3 -> 0.14.1
Date: Wed, 28 Oct 2026 12:54:21 +0000
Message-ID: <580039.patch.8d210aff8cef@nixpkgs.nixlore.dev>
In-Reply-To: <580039@nixpkgs.nixlore.dev>
References: <580039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580039/commits/8d210aff8cef0a96f088daff089d007fea13c766
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gocron/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gocron/package.nix b/pkgs/by-name/go/gocron/package.nix
index d6ce2f6d7c6c..2d3cdc7fa6a7 100644
--- a/pkgs/by-name/go/gocron/package.nix
+++ b/pkgs/by-name/go/gocron/package.nix
@@ -14,14 +14,14 @@
 buildGo127Module (finalAttrs: {
 
   pname = "gocron";
-  version = "0.13.3";
+  version = "0.14.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "flohoss";
     repo = "gocron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cePoirTNTb+tXJE57et9lkV4aNAvzp4w8hGWX+RdZ+c=";
+    hash = "sha256-kZZVvqKvUPh4K6cfeacHq4/f7mh9Ps46e3xnE1OYFEA=";
   };
 
   gocron-web = buildNpmPackage (finalAttrsWebassets: {
@@ -29,7 +29,7 @@ buildGo127Module (finalAttrs: {
     src = "${finalAttrs.src}/web";
     inherit (finalAttrs) version;
 
-    npmDepsHash = "sha256-pDw7wtMU7DMpfpCK9wt7wVbH8s0t2U1r3gRmSj0kBLY=";
+    npmDepsHash = "sha256-iBoiL7E6W/jKHTCV5yoGbS+S6oJPfFZtVAboeKVYuU4=";
 
     dontNpmInstall = true;
 
@@ -43,7 +43,7 @@ buildGo127Module (finalAttrs: {
 
   });
 
-  vendorHash = "sha256-ML0bZX1pyqM73ttDUNeE0bcP+qcgVJW3rkGOc+4y+T4=";
+  vendorHash = "sha256-sN3eqSISQ3Zw6siT88cVgz6liDzg2M/aI83f20ZWM6Q=";
 
   postPatch = ''
     substituteInPlace handlers/web.go \
