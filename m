From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eslint: add mdaniels5757 as comaintainer
Date: Fri, 28 Nov 2025 23:13:25 +0000
Message-ID: <466089.patch.59f5f3c3e61a@nixpkgs.nixlore.dev>
In-Reply-To: <466089@nixpkgs.nixlore.dev>
References: <466089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466089/commits/59f5f3c3e61a6ccd8db063b3a300892cac589058
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08eeb6c1fb8e8cb025a82c6c815d939cbc22f062)
---
 pkgs/by-name/es/eslint/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/eslint/package.nix b/pkgs/by-name/es/eslint/package.nix
index 91e0a7cd3f3c..aeae03a995aa 100644
--- a/pkgs/by-name/es/eslint/package.nix
+++ b/pkgs/by-name/es/eslint/package.nix
@@ -2,7 +2,6 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  stdenv,
 }:
 buildNpmPackage rec {
   pname = "eslint";
@@ -34,6 +33,9 @@ buildNpmPackage rec {
     description = "Find and fix problems in your JavaScript code";
     homepage = "https://eslint.org";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.onny ];
+    maintainers = with lib.maintainers; [
+      mdaniels5757
+      onny
+    ];
   };
 }
