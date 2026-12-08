From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniroute: 3.8.54-hotfix.1 -> 3.8.55
Date: Tue, 08 Dec 2026 10:14:22 +0000
Message-ID: <599155.patch.5e84d1158185@nixpkgs.nixlore.dev>
In-Reply-To: <599155@nixpkgs.nixlore.dev>
References: <599155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599155/commits/5e84d1158185076c077f92ac786e6f78b479d000
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
