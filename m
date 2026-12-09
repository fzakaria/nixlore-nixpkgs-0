From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsite: 0.6.0-unstable-2026-11-17 -> 0.7.0-unstable-2026-11-24
Date: Wed, 09 Dec 2026 19:30:43 +0000
Message-ID: <599990.patch.a6c66a5cd7fe@nixpkgs.nixlore.dev>
In-Reply-To: <599990@nixpkgs.nixlore.dev>
References: <599990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599990/commits/a6c66a5cd7fed995bb437191ddc549a488ae7dba
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07d9e021aef3d900b1422981cd9651279c016bac)
---
 pkgs/by-name/pk/pkgsite/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pk/pkgsite/package.nix b/pkgs/by-name/pk/pkgsite/package.nix
index 7ba4e9dba29c..210b52d144fa 100644
--- a/pkgs/by-name/pk/pkgsite/package.nix
+++ b/pkgs/by-name/pk/pkgsite/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule {
   pname = "pkgsite";
-  version = "0.6.0-unstable-2026-11-17";
+  version = "0.7.0-unstable-2026-11-24";
 
   src = fetchFromGitHub {
     owner = "golang";
     repo = "pkgsite";
-    rev = "77f8e638b02c1a1b10b17141789f60f007402fa1";
-    hash = "sha256-KDPyhZ/G/t45EpGdGYVeDQ55sLop4IFBKXYLimSTpvs=";
+    rev = "5cdc9874e632134a9e6731363058ee74398fc0ba";
+    hash = "sha256-Y8XSu8HFI2C2WBIO/ooAXF/J/cCl4I3v4M85PegTnjs=";
   };
 
-  vendorHash = "sha256-szZUBy8Y4E22msGLshiDCQWJFfz9vn9oK1zb2QVUcjs=";
+  vendorHash = "sha256-5zVjM8FENCWNa+zxjIPzY6uV8+j5L3jsqoFtfouRVkA=";
 
   subPackages = [ "cmd/pkgsite" ];
 
