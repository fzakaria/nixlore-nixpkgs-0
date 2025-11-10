From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vrcx: 2025.10.11 -> 2025.10.27
Date: Mon, 10 Nov 2025 18:54:55 +0000
Message-ID: <460426.patch.3a5f5a7fcebd@nixpkgs.nixlore.dev>
In-Reply-To: <460426@nixpkgs.nixlore.dev>
References: <460426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460426/commits/3a5f5a7fcebd82ee069b14aab8fbf0fbaa60be1c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 23a6ee04d7fa3f31350308b6cb8589fe230164e9)
---
 pkgs/by-name/vr/vrcx/deps.json   | 37 ++++++++++++++------------------
 pkgs/by-name/vr/vrcx/package.nix | 12 +++++------
 2 files changed, 22 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/deps.json b/pkgs/by-name/vr/vrcx/deps.json
index 3fd3e1ebb50c..907d3845da09 100644
--- a/pkgs/by-name/vr/vrcx/deps.json
+++ b/pkgs/by-name/vr/vrcx/deps.json
@@ -96,8 +96,8 @@
   },
   {
     "pname": "Microsoft.Win32.SystemEvents",
-    "version": "9.0.8",
-    "hash": "sha256-c5gFYcyAO7OgG3K+QPh0HrKJ4GKLIR0R9E69zf0TImk="
+    "version": "9.0.9",
+    "hash": "sha256-5p9c8PwLC5whnkDnk7BvMLIln2RuaKdzdLjpUZDHU98="
   },
   {
     "pname": "Newtonsoft.Json",
@@ -106,13 +106,13 @@
   },
   {
     "pname": "Newtonsoft.Json",
-    "version": "13.0.3",
-    "hash": "sha256-hy/BieY4qxBWVVsDqqOPaLy1QobiIapkbrESm6v2PHc="
+    "version": "13.0.4",
+    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
   },
   {
     "pname": "NLog",
-    "version": "6.0.3",
-    "hash": "sha256-lrF4+wTsVr7/hD9sJVAMk3+zwH7JMoOEw/pCZm3ki4g="
+    "version": "6.0.5",
+    "hash": "sha256-aP7PsAkzjlZF6m1Tr87dX+5X0YIGov7DrTrIdsqhLUY="
   },
   {
     "pname": "runtime.any.System.Runtime",
@@ -181,8 +181,8 @@
   },
   {
     "pname": "System.CodeDom",
-    "version": "9.0.8",
-    "hash": "sha256-gDsK8Vc4RQvg1erKCpP4GH2OzV6icGD3UHymANiQ1n4="
+    "version": "9.0.9",
+    "hash": "sha256-ajVuEZIA63vQBPPw/SgoTDSA+gGAU7V+QCcBts1LiTE="
   },
   {
     "pname": "System.Collections.Immutable",
@@ -231,13 +231,13 @@
   },
   {
     "pname": "System.Drawing.Common",
-    "version": "9.0.8",
-    "hash": "sha256-D+mrysKnc/zxYLt3tvTBKGO5HXGJTSZU5oOJ5X5EHDs="
+    "version": "9.0.9",
+    "hash": "sha256-gupTW+JBaIaifxULV5m2Q8fccXIboeGd3FI33cn4MFs="
   },
   {
     "pname": "System.Management",
-    "version": "9.0.8",
-    "hash": "sha256-n6lutagH+MqKDTL0fc0yK1YgreGR4IlP/O0y1fjOqIg="
+    "version": "9.0.9",
+    "hash": "sha256-BjnQqiA2z8SkicxP+71lR+WGrBHz9np7MlCUE3oO8IM="
   },
   {
     "pname": "System.Memory",
@@ -316,19 +316,14 @@
   },
   {
     "pname": "System.Text.Json",
-    "version": "9.0.8",
-    "hash": "sha256-CEoLOj0KeuctK2jXd6yZ+/5yx4apsEh7+xsJH95h/1c="
+    "version": "9.0.9",
+    "hash": "sha256-I+GCgXZZUtgAta94BIBqy72HnZJ3egzNBOTxnVy2Ur8="
   },
   {
     "pname": "System.Text.RegularExpressions",
     "version": "4.3.1",
     "hash": "sha256-DxsEZ0nnPozyC1W164yrMUXwnAdHShS9En7ImD/GJMM="
   },
-  {
-    "pname": "System.Threading.Channels",
-    "version": "8.0.0",
-    "hash": "sha256-c5TYoLNXDLroLIPnlfyMHk7nZ70QAckc/c7V199YChg="
-  },
   {
     "pname": "System.Threading.Tasks.Extensions",
     "version": "4.5.4",
@@ -341,7 +336,7 @@
   },
   {
     "pname": "Websocket.Client",
-    "version": "5.2.0",
-    "hash": "sha256-5sVfK1iHclxunfm0ioSFFyo5tG8lPfchClBi4YgeJT4="
+    "version": "5.3.0",
+    "hash": "sha256-FgrtCEVMspgLx5jRwJobE1oiK+dWCl4cXoIfH2/kSGk="
   }
 ]
diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index db80c19e8455..9b1545f322d7 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -4,30 +4,30 @@
   buildDotnetModule,
   dotnetCorePackages,
   buildNpmPackage,
-  electron_37,
+  electron_38,
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
   stdenv,
 }:
 let
-  electron = electron_37;
+  electron = electron_38;
   dotnet = dotnetCorePackages.dotnet_9;
 in
 buildNpmPackage (finalAttrs: {
   pname = "vrcx";
-  version = "2025.10.11";
+  version = "2025.10.27";
 
   src = fetchFromGitHub {
     repo = "VRCX";
     owner = "vrcx-team";
-    rev = "cb6bc979d9371b89b289b6cb0bb8b6f60b350bc7";
-    hash = "sha256-0LnFXSLyby5b2gSIse7Qld4cQlwNAFHSuGGqk6B9TZY=";
+    rev = "5c3d076e10f7edb09831fba0d5ad44036a43a401";
+    hash = "sha256-XLzUfOXqikJOb8cmnpMI/SLeF6Jnuo4Xvmi8jfgt71Q=";
   };
 
   makeCacheWritable = true;
   npmFlags = [ "--ignore-scripts" ];
-  npmDepsHash = "sha256-giWeXrsiFaZOh5zs7L4L0w3wcnD/F3TyrMM/POfOTvE=";
+  npmDepsHash = "sha256-pghoOI/lotorjCAFGoFjhEx3H7h9J8LhctCMfk6ZTYI=";
 
   nativeBuildInputs = [
     makeWrapper
