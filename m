From: "sh0uv1" <mirantuten@yandex.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] httptoolkit: 1.26.0 -> 1.27.1
Date: Mon, 31 Aug 2026 20:12:06 +0000
Message-ID: <558526.patch.6b6bf3eda997@nixpkgs.nixlore.dev>
In-Reply-To: <558526@nixpkgs.nixlore.dev>
References: <558526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558526/commits/6b6bf3eda99761f7e63b782766ce247a7bfc77fc
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
