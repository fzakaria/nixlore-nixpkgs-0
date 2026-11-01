From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] sparrow: 2.5.5 -> 2.5.6
Date: Sun, 01 Nov 2026 20:10:45 +0000
Message-ID: <581908.patch.c02abd9319bc@nixpkgs.nixlore.dev>
In-Reply-To: <581908@nixpkgs.nixlore.dev>
References: <581908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581908/commits/c02abd9319bc869ed590727034f9388577e31a78
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69906ad1f1342b2abda4e1656953b403beabb391)
---
 pkgs/by-name/sp/sparrow/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index 144842816ccb..b1ae8d9adb02 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -24,7 +24,7 @@
 }:
 
 let
-  version = "2.5.5";
+  version = "2.5.6";
 
   openjdk = zulu25.override { enableJavaFX = true; };
 
@@ -53,8 +53,8 @@ let
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrowwallet-${version}-${sparrowArch}.tar.gz";
     hash =
       {
-        x86_64-linux = "sha256-fopZv35yk72SRRjdqOp3R2lmNCl95Uh4wcX1zbUoVZ0=";
-        aarch64-linux = "sha256-E9DOz3juTDxDkO5dwfNUq4pI9a1B28BsQZfGpyTqCb4=";
+        x86_64-linux = "sha256-YIWhaob+tIpjf6afDsSpLhsMHw7bS6dtZ3oKFYmE7xU=";
+        aarch64-linux = "sha256-vSpAPsWgOUN/D/OelrHiluSloDj5WGk2hskEPIP1zks=";
       }
       ."${stdenvNoCC.hostPlatform.system}";
 
@@ -85,12 +85,12 @@ let
 
   manifest = fetchurl {
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt";
-    hash = "sha256-/beBl+4nD9CZLQn0OsiZxWKaJTmyHaQi/devyImEJI8=";
+    hash = "sha256-6EvoaVgK4/tgo9BfvoTHA2CNSDrYiJ3w2OieNMRGwZs=";
   };
 
   manifestSignature = fetchurl {
     url = "https://github.com/sparrowwallet/sparrow/releases/download/${version}/sparrow-${version}-manifest.txt.asc";
-    hash = "sha256-kk4rC68Ij/mUeSgX1bw7x4unUeriFsmcruBky1pbYro=";
+    hash = "sha256-XTYOOG4pwmLU1Xtdg3yZSJ1rW+HBEFhZEfpY/Z66IQM=";
   };
 
   publicKey = ./publickey.asc;
