From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgpool: 4.7.3 -> 4.7.4
Date: Fri, 11 Dec 2026 04:26:44 +0000
Message-ID: <600622.patch.ed29dedbda93@nixpkgs.nixlore.dev>
In-Reply-To: <600622@nixpkgs.nixlore.dev>
References: <600622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600622/commits/ed29dedbda9391fcaa0cba51ecb8f4066ac17df0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1791123c825c4ffc19ab7f247a75b5bd7f19dd78)
---
 pkgs/by-name/pg/pgpool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
index 15a3a930caa0..48311102f1b9 100644
--- a/pkgs/by-name/pg/pgpool/package.nix
+++ b/pkgs/by-name/pg/pgpool/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pgpool";
-  version = "4.7.3";
+  version = "4.7.4";
 
   outputs = [
     "out"
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pgpool";
     repo = "pgpool2";
     tag = "V${lib.replaceString "." "_" finalAttrs.version}";
-    hash = "sha256-0EGYBuACT06wofVNpQXb+EzqrOTsRTW1QtgPj5Sj1QM=";
+    hash = "sha256-e2GBdmGr8klQEDGHo4YhLx940n41dN+kMbfV/S/8Abw=";
   };
 
   patches = [
