From: "Adrian Perez" <adrian@adrianperez.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] daisydisk: 4.32 -> 4.33.2
Date: Sat, 25 Apr 2026 16:42:05 +0000
Message-ID: <513401.patch.4303bd710041@nixpkgs.nixlore.dev>
In-Reply-To: <513401@nixpkgs.nixlore.dev>
References: <513401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513401/commits/4303bd71004144d4eff58b920d734d0287649663
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fa47dc9a1071966159bf845a6e7238a283e91090)
---
 pkgs/by-name/da/daisydisk/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/daisydisk/package.nix b/pkgs/by-name/da/daisydisk/package.nix
index eeea25bd4731..2894bb37728f 100644
--- a/pkgs/by-name/da/daisydisk/package.nix
+++ b/pkgs/by-name/da/daisydisk/package.nix
@@ -8,14 +8,13 @@
   common-updater-scripts,
   writeShellApplication,
 }:
-
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "daisydisk";
-  version = "4.32";
+  version = "4.33.2";
 
   src = fetchzip {
     url = "https://daisydiskapp.com/download/DaisyDisk.zip";
-    hash = "sha256-HRW851l3zCq43WmLkElvVlIEmfCsCUMFw/LL2cPa2Xk=";
+    hash = "sha256-YkXjaDbnwkQUsfhzCA5xQ6C6NGjQV6qj7znyjcKgwIg=";
     stripRoot = false;
   };
 
