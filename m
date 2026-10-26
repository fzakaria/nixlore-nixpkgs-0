From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plumed: 2.10.1 -> 2.10.2
Date: Mon, 26 Oct 2026 16:12:20 +0000
Message-ID: <579291.patch.0b3ec530c739@nixpkgs.nixlore.dev>
In-Reply-To: <579291@nixpkgs.nixlore.dev>
References: <579291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579291/commits/0b3ec530c7398bb8e80d7edc37b19d4ef632a1b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plumed/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/plumed/package.nix b/pkgs/by-name/pl/plumed/package.nix
index a8cdeed578a2..1f8026425e87 100644
--- a/pkgs/by-name/pl/plumed/package.nix
+++ b/pkgs/by-name/pl/plumed/package.nix
@@ -13,7 +13,7 @@ assert !blas.isILP64;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "plumed";
-  version = "2.10.1";
+  version = "2.10.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "plumed";
     repo = "plumed2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-K22IE4bMk6b96Ac2yA2+dfGqy4BeoRuymYBk5hwrVok=";
+    hash = "sha256-IHmELGzF4LjpNNPuojT+QJ2rKt2d5zPhGixFDYbwTg0=";
   };
 
   postPatch = ''
