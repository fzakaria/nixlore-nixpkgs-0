From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gb-backup: 0-unstable-2026-08-17 -> 0-unstable-2026-11-10
Date: Wed, 11 Nov 2026 08:19:06 +0000
Message-ID: <586605.patch.d0e832b9b056@nixpkgs.nixlore.dev>
In-Reply-To: <586605@nixpkgs.nixlore.dev>
References: <586605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586605/commits/d0e832b9b05656fedcfc26cf2f67a38959b8f051
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gb-backup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gb/gb-backup/package.nix b/pkgs/by-name/gb/gb-backup/package.nix
index 9d5dfa3ef2e1..5049f786cb03 100644
--- a/pkgs/by-name/gb/gb-backup/package.nix
+++ b/pkgs/by-name/gb/gb-backup/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "gb-backup";
-  version = "0-unstable-2026-08-17";
+  version = "0-unstable-2026-11-10";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "leijurv";
     repo = "gb";
-    rev = "aa8dcb67edb6b6df47897364d6f5f77f1ec7f485";
-    hash = "sha256-0G54vz3+//QcYo2hX+HBUOBd6oSUUbqSzCv1fyoRjuA=";
+    rev = "2fda32c0af235cfa32af537c52dd31987eba5956";
+    hash = "sha256-sGHgfhVTGwB6369OWkcqgrVmHTB4FS15fC3Fz0L0TEo=";
   };
 
   vendorHash = "sha256-fjOIp2LUBaAPAPMxU2T+qbIQZgmVa0vNPYzW2hOsBr8=";
