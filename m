From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniroute: 3.8.54-hotfix.1 -> 3.8.55
Date: Thu, 10 Dec 2026 19:55:21 +0000
Message-ID: <600470.patch.6545738d79bd@nixpkgs.nixlore.dev>
In-Reply-To: <600470@nixpkgs.nixlore.dev>
References: <600470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600470/commits/6545738d79bd57f9b974080ddbbb873f7a452de5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5e84d1158185076c077f92ac786e6f78b479d000)
---
 pkgs/by-name/om/omniroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index f0e44e5f9fdb..0db62cb6bcde 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -20,7 +20,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "omniroute";
-  version = "3.8.54-hotfix.1";
+  version = "3.8.55";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     owner = "cheaper-inference";
     repo = "OmniRoute";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HQ3T9D36Ln7uhqI+3Ne7ltUzA7SIRAowVg1Nk71Touc=";
+    hash = "sha256-ULyE2q7+6APWARF1CQC5l96l+NwVx0P7mAKI69cR4j0=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-d2vCtoU8RF3ctDsE6i3WgJSSVVfkAKNT8xRsrQOQ8A8=";
+  npmDepsHash = "sha256-uJKnbCggiV2EJHNdFLZfVTtlglfmThgSAD/JrmZghBU=";
 
   env = {
     # Prevent onnxruntime-node to download GPU support files
