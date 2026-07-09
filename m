From: "Nikola Knezevic" <nikola@knezevic.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove knl from maintainers
Date: Thu, 09 Jul 2026 07:49:56 +0000
Message-ID: <539850.patch.0158258a899a@nixpkgs.nixlore.dev>
In-Reply-To: <539850@nixpkgs.nixlore.dev>
References: <539850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539850/commits/0158258a899ab95409186ce57aa31d57c6b19df3
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no capacity at the moment to work on any of these
packages, that I don't use anymore.
---
 pkgs/by-name/gr/grpcurl/package.nix   | 2 +-
 pkgs/by-name/is/isomd5sum/package.nix | 2 +-
 pkgs/by-name/pr/prek/package.nix      | 2 +-
 pkgs/by-name/re/refurb/package.nix    | 2 +-
 pkgs/by-name/ze/zed/package.nix       | 4 +---
 5 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gr/grpcurl/package.nix b/pkgs/by-name/gr/grpcurl/package.nix
index 7ea9df310121..3e96e74239ea 100644
--- a/pkgs/by-name/gr/grpcurl/package.nix
+++ b/pkgs/by-name/gr/grpcurl/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     description = "Like cURL, but for gRPC: Command-line tool for interacting with gRPC servers";
     homepage = "https://github.com/fullstorydev/grpcurl";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ knl ];
+    maintainers = [ ];
     mainProgram = "grpcurl";
   };
 })
diff --git a/pkgs/by-name/is/isomd5sum/package.nix b/pkgs/by-name/is/isomd5sum/package.nix
index d15c959acc87..a596458c2cfa 100644
--- a/pkgs/by-name/is/isomd5sum/package.nix
+++ b/pkgs/by-name/is/isomd5sum/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Utilities for working with md5sum implanted in ISO images";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ knl ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/pr/prek/package.nix b/pkgs/by-name/pr/prek/package.nix
index 7d791d9cd57e..90396474384d 100644
--- a/pkgs/by-name/pr/prek/package.nix
+++ b/pkgs/by-name/pr/prek/package.nix
@@ -56,6 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "prek";
     changelog = "https://github.com/j178/prek/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = [ lib.licenses.mit ];
-    maintainers = [ lib.maintainers.knl ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/re/refurb/package.nix b/pkgs/by-name/re/refurb/package.nix
index d695676dbe8c..f5d25cc688c5 100644
--- a/pkgs/by-name/re/refurb/package.nix
+++ b/pkgs/by-name/re/refurb/package.nix
@@ -57,6 +57,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "refurb";
     homepage = "https://github.com/dosisod/refurb";
     license = with lib.licenses; [ gpl3Only ];
-    maintainers = with lib.maintainers; [ knl ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ze/zed/package.nix b/pkgs/by-name/ze/zed/package.nix
index 0aa12c6d857e..42e59a4d4800 100644
--- a/pkgs/by-name/ze/zed/package.nix
+++ b/pkgs/by-name/ze/zed/package.nix
@@ -45,8 +45,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://zed.brimdata.io";
     changelog = "https://github.com/brimdata/zed/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      knl
-    ];
+    maintainers = [ ];
   };
 })
