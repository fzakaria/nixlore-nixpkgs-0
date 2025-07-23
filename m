From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gash: 0.3.0 -> 0.3.1
Date: Wed, 23 Jul 2025 08:11:23 +0000
Message-ID: <427683.patch.32a3c1035fe6@nixpkgs.nixlore.dev>
In-Reply-To: <427683@nixpkgs.nixlore.dev>
References: <427683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427683/commits/32a3c1035fe6d5b1f84552d58fa8616ce84009d4
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gash/package.nix b/pkgs/by-name/ga/gash/package.nix
index 199c9f1a0243..bd2eb12289f3 100644
--- a/pkgs/by-name/ga/gash/package.nix
+++ b/pkgs/by-name/ga/gash/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gash";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchurl {
-    url = "mirror://savannah/gash/gash-${finalAttrs.version}.tar.gz";
-    hash = "sha256-VGrsaRBo1nfFjd/BVpXbn4CGFuGfpzMi1Ppno8iXwqk=";
+    url = "mirror://gnu/guix/mirror/gash-${finalAttrs.version}.tar.gz";
+    hash = "sha256-RwPWo+Kg3ztZCC1Ku7vJXlr2Fp/OZGCTjC7O6eaPPBk=";
   };
 
   strictDeps = true;
