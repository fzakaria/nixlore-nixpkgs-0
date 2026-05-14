From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] thumbdrives: 0.3.2 -> 24338890799c4b3435a07406a19f23ae37a9222a
Date: Thu, 14 May 2026 12:09:32 +0000
Message-ID: <520086.patch.d89daeb8627d@nixpkgs.nixlore.dev>
In-Reply-To: <520086@nixpkgs.nixlore.dev>
References: <520086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520086/commits/d89daeb8627d379d0aa8f139010838a4928140ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thumbdrives/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thumbdrives/package.nix b/pkgs/by-name/th/thumbdrives/package.nix
index 7c4589053fd1..7f36b4bdc361 100644
--- a/pkgs/by-name/th/thumbdrives/package.nix
+++ b/pkgs/by-name/th/thumbdrives/package.nix
@@ -16,7 +16,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "thumbdrives";
-  version = "0.3.2";
+  version = "24338890799c4b3435a07406a19f23ae37a9222a";
 
   pyproject = false;
 
@@ -24,7 +24,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "~martijnbraam";
     repo = "thumbdrives";
     rev = finalAttrs.version;
-    hash = "sha256-Mh3NSEYscnzw6kjR9m0XbTygj07cIQwdyLcdLpfKi3Y=";
+    hash = "sha256-+y8C1Ij+QX4ACZQlgYAumrmaDCyx+7645OR/gBu+XbU=";
   };
 
   postPatch = ''
