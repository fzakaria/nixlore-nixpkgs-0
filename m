From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptime-kuma: 2.5.12 -> 2.5.13
Date: Sat, 05 Dec 2026 14:56:02 +0000
Message-ID: <597958.patch.c407f6e9955b@nixpkgs.nixlore.dev>
In-Reply-To: <597958@nixpkgs.nixlore.dev>
References: <597958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597958/commits/c407f6e9955b67b97b5d0f26e6131939cd5903a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 880d141f89f63db8f6f38ebe5210bd2fc06db3ca)
---
 pkgs/by-name/up/uptime-kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 4c259909ac72..b3c4e7c6043b 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -9,7 +9,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "uptime-kuma";
-  version = "2.5.12";
+  version = "2.5.13";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -18,10 +18,10 @@ buildNpmPackage (finalAttrs: {
     owner = "louislam";
     repo = "uptime-kuma";
     tag = finalAttrs.version;
-    hash = "sha256-AibXoazv1d79ORKF4CERMz0LauTxO2wAGohDd1szz5U=";
+    hash = "sha256-4pmSkrEa4YdIyNuxfY1umt1QKYqpQX3O7ZUEqH1f6ws=";
   };
 
-  npmDepsHash = "sha256-qR2DmvaflGcsACy4Jb91SY2XBB4HlCJOTG1iUHTSHUc=";
+  npmDepsHash = "sha256-zwTMcKE9H6uQYtBhsPgjoi00NQ4rzj2o3DRtVI3OQbo=";
 
   patches = [
     # Fixes the permissions of the database being not set correctly
