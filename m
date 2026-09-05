From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] httptoolkit: 1.26.0 -> 1.27.1
Date: Sat, 05 Sep 2026 17:35:07 +0000
Message-ID: <560265.patch.759fcd6f037d@nixpkgs.nixlore.dev>
In-Reply-To: <560265@nixpkgs.nixlore.dev>
References: <560265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560265/commits/759fcd6f037dd257352b1358317ed4a79d6287c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6b6bf3eda99761f7e63b782766ce247a7bfc77fc)
---
 pkgs/by-name/ht/httptoolkit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ht/httptoolkit/package.nix b/pkgs/by-name/ht/httptoolkit/package.nix
index c72ffcc910c4..b5e50f681ea5 100644
--- a/pkgs/by-name/ht/httptoolkit/package.nix
+++ b/pkgs/by-name/ht/httptoolkit/package.nix
@@ -22,13 +22,13 @@ buildNpmPackage (finalAttrs: {
 
   # update together with httptoolkit-server
   # nixpkgs-update: no auto update
-  version = "1.26.0";
+  version = "1.27.1";
 
   src = fetchFromGitHub {
     owner = "httptoolkit";
     repo = "httptoolkit-desktop";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WEl0DGYdq1qa5zNEVO6L8TW6lgNTI0NdL0YXeR3Z0BI=";
+    hash = "sha256-6DvfAjMIdLngwnBsUJywlFPUoKM8fgALYrmWu6QT5ow=";
   };
 
   patches = [
@@ -40,7 +40,7 @@ buildNpmPackage (finalAttrs: {
       --replace-fail "@out@" "$out"
   '';
 
-  npmDepsHash = "sha256-fGVxHhJU/1ZsRyX3AnP6jM/jkY0PZHKDA1tb2z06lLs=";
+  npmDepsHash = "sha256-NF1FVh86pQdgqcYzqTHEzjM5x4jJamOqsculkyHyVEM=";
 
   makeCacheWritable = true;
 
