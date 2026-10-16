From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuios: 0.9.3 -> 0.10.0
Date: Fri, 16 Oct 2026 13:38:58 +0000
Message-ID: <574847.patch.674d114acd00@nixpkgs.nixlore.dev>
In-Reply-To: <574847@nixpkgs.nixlore.dev>
References: <574847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574847/commits/674d114acd009350aaeab6e7ac56147017036392
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Gaurav-Gosain/tuios/releases/tag/v0.10.0
---
 pkgs/by-name/tu/tuios/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuios/package.nix b/pkgs/by-name/tu/tuios/package.nix
index 90bfb1624748..cbf41db7512b 100644
--- a/pkgs/by-name/tu/tuios/package.nix
+++ b/pkgs/by-name/tu/tuios/package.nix
@@ -10,16 +10,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "tuios";
-  version = "0.9.3";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "Gaurav-Gosain";
     repo = "tuios";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3DtqHvHIg6tiVh27b2s+ZiTJ2gwU7sLxV/GBDcsagj8=";
+    hash = "sha256-dV0iDTm52+5x4EqlwDWXQQG20DVBDCavT4IZcUSsnm0=";
   };
 
-  vendorHash = "sha256-PY+asXiKQnqPo7axtvmCFaiYo7QSPofJSLF0yCn4teY=";
+  vendorHash = "sha256-a9Jy56b5vwFex9MGaXye8KTrrfUlyGqQKFMspnFIsaA=";
 
   ldflags = [
     "-s"
