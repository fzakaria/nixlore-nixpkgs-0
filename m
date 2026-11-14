From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] timeshift: 26.09.0 -> 26.11.0
Date: Sat, 14 Nov 2026 08:37:44 +0000
Message-ID: <588021.patch.243a017a94ed@nixpkgs.nixlore.dev>
In-Reply-To: <588021@nixpkgs.nixlore.dev>
References: <588021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588021/commits/243a017a94ed18f0d7ddcbdc614e1721fed1a652
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/timeshift/compare/26.09.0...26.11.0
---
 pkgs/applications/backup/timeshift/unwrapped.nix | 4 ++--
 pkgs/applications/backup/timeshift/wrapper.nix   | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
index 1026d0ed6d44..1b4b8cd4e25e 100644
--- a/pkgs/applications/backup/timeshift/unwrapped.nix
+++ b/pkgs/applications/backup/timeshift/unwrapped.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "timeshift";
-  version = "26.09.0";
+  version = "26.11.0";
   outputs = [
     "out"
     "man"
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "timeshift";
     tag = finalAttrs.version;
-    hash = "sha256-mMG3rMC4wH8bpwfEntEJfFhn8gXoZf7iLraxTysttQ8=";
+    hash = "sha256-MVBV6INYnZNQu2CFC1kcrOXOfA8l2zYpkg/dFctPOMc=";
   };
 
   postPatch = ''
diff --git a/pkgs/applications/backup/timeshift/wrapper.nix b/pkgs/applications/backup/timeshift/wrapper.nix
index 1c9829044062..144463b78da6 100644
--- a/pkgs/applications/backup/timeshift/wrapper.nix
+++ b/pkgs/applications/backup/timeshift/wrapper.nix
@@ -6,6 +6,7 @@
   librsvg,
   lndir,
   shared-mime-info,
+  xapp-symbolic-icons,
 }:
 
 timeshift-unwrapped: runtimeDeps:
@@ -43,6 +44,7 @@ stdenvNoCC.mkDerivation {
           gdk-pixbuf
           librsvg
           shared-mime-info
+          xapp-symbolic-icons
         ]
       }"
       "''${makeWrapperArgs[@]}"
