From: "Adrian Perez" <adrian@adrianperez.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] daisydisk: 4.3.1 -> 4.3.2
Date: Sat, 25 Apr 2026 16:42:04 +0000
Message-ID: <513401.patch.7d5b45a13bcf@nixpkgs.nixlore.dev>
In-Reply-To: <513401@nixpkgs.nixlore.dev>
References: <513401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513401/commits/7d5b45a13bcf73ac777903460822c90008f9a674
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1aaf9e432a34631d3ba3086a34b6f327c683b135)
---
 pkgs/by-name/da/daisydisk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/daisydisk/package.nix b/pkgs/by-name/da/daisydisk/package.nix
index c6309a84d5c0..eeea25bd4731 100644
--- a/pkgs/by-name/da/daisydisk/package.nix
+++ b/pkgs/by-name/da/daisydisk/package.nix
@@ -11,11 +11,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "daisydisk";
-  version = "4.31";
+  version = "4.32";
 
   src = fetchzip {
     url = "https://daisydiskapp.com/download/DaisyDisk.zip";
-    hash = "sha256-z0F1sHihmXR5hN/AwrxLr9ZxfcCN+OSeWvWBe+qwWMU=";
+    hash = "sha256-HRW851l3zCq43WmLkElvVlIEmfCsCUMFw/LL2cPa2Xk=";
     stripRoot = false;
   };
 
