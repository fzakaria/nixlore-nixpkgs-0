From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gb-backup: 0-unstable-2026-06-05 -> 0-unstable-2026-08-17
Date: Wed, 26 Aug 2026 11:19:47 +0000
Message-ID: <556702.patch.06ffd498a890@nixpkgs.nixlore.dev>
In-Reply-To: <556702@nixpkgs.nixlore.dev>
References: <556702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556702/commits/06ffd498a890116308c8cc82dca3946a09bfe990
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gb-backup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gb/gb-backup/package.nix b/pkgs/by-name/gb/gb-backup/package.nix
index 95229a822702..9d5dfa3ef2e1 100644
--- a/pkgs/by-name/gb/gb-backup/package.nix
+++ b/pkgs/by-name/gb/gb-backup/package.nix
@@ -7,15 +7,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "gb-backup";
-  version = "0-unstable-2026-06-05";
+  version = "0-unstable-2026-08-17";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "leijurv";
     repo = "gb";
-    rev = "d388723a2cbed495bcf1793aa0958a9ba4f3d6b9";
-    hash = "sha256-um2wMfHdEL3GkILtM7R/bNW17pknq0M/CCfHPlu6/58=";
+    rev = "aa8dcb67edb6b6df47897364d6f5f77f1ec7f485";
+    hash = "sha256-0G54vz3+//QcYo2hX+HBUOBd6oSUUbqSzCv1fyoRjuA=";
   };
 
   vendorHash = "sha256-fjOIp2LUBaAPAPMxU2T+qbIQZgmVa0vNPYzW2hOsBr8=";
