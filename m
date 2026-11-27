From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_workout-tracker:_2.10.1_=E2=86=92_2.11.0?=
Date: Fri, 27 Nov 2026 17:18:31 +0000
Message-ID: <594268.patch.c0f54eef4adc@nixpkgs.nixlore.dev>
In-Reply-To: <594268@nixpkgs.nixlore.dev>
References: <594268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594268/commits/c0f54eef4adccff2de624c7a65685e85c646aa84
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/workout-tracker/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wo/workout-tracker/package.nix b/pkgs/by-name/wo/workout-tracker/package.nix
index 6572fea1e48d..ffc0c5d73db0 100644
--- a/pkgs/by-name/wo/workout-tracker/package.nix
+++ b/pkgs/by-name/wo/workout-tracker/package.nix
@@ -8,19 +8,19 @@
 }:
 let
   pname = "workout-tracker";
-  version = "2.10.1";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
     repo = "workout-tracker";
     tag = "v${version}";
-    hash = "sha256-sISgUNrs3mRGyAG9i/BFV6DAUM3v+07FDWTLVxmTDnU=";
+    hash = "sha256-GGaoV9dk15OD2pKv5hcNe7vB/hktx3fsK9VIVeQylnY=";
   };
 
   assets = buildNpmPackage {
     pname = "${pname}-assets";
     inherit version src;
-    npmDepsHash = "sha256-gY5xkP/MxVLiUz1O69uOw1VpqnKUKXonecgjadKHsxQ=";
+    npmDepsHash = "sha256-zpqxhDBdLOdTk0uwJNpDGd/bWQE0CMiTQO9XkpkGZTE=";
     makeCacheWritable = true;
     postPatch = ''
       cd frontend
@@ -35,7 +35,7 @@ in
 buildGoModule {
   inherit pname version src;
 
-  vendorHash = "sha256-Val73lO3Ris3ufJUh3XYLo0p8gWHsHdDSlJyHRVHJ/4=";
+  vendorHash = "sha256-EYrAv3cd4WiA1k6s+C1I4yiv3IEfawHM5gBSNc7dFHo=";
 
   postPatch = ''
     rm -r assets
