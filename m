From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] gklib: 5.1.1-unstable-2023-03-27 -> 5.1.1-unstable-2025-07-15
Date: Thu, 18 Sep 2025 16:15:14 +0000
Message-ID: <444054.patch.47fec8041dac@nixpkgs.nixlore.dev>
In-Reply-To: <444054@nixpkgs.nixlore.dev>
References: <444054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444054/commits/47fec8041dacddf204da3788782c1dd2138498a8
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required for cmake 4 compat
---
 pkgs/by-name/gk/gklib/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gk/gklib/package.nix b/pkgs/by-name/gk/gklib/package.nix
index 9b682326b98f..bb3fa4fe1fc3 100644
--- a/pkgs/by-name/gk/gklib/package.nix
+++ b/pkgs/by-name/gk/gklib/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gklib";
-  version = "5.1.1-unstable-2023-03-27";
+  version = "5.1.1-unstable-2025-07-15";
 
   src = fetchFromGitHub {
     owner = "KarypisLab";
     repo = "GKlib";
-    rev = "8bd6bad750b2b0d90800c632cf18e8ee93ad72d7";
-    hash = "sha256-tunepMLaRDR5FQVL/9S7/w6e1j+f2+pg01H/0/z/ZCI=";
+    rev = "6e7951358fd896e2abed7887196b6871aac9f2f8";
+    hash = "sha256-jT0hT5Y3E8GnE8OJWzDj5rtz9s59sMEXLduUnBV0I0Y=";
   };
 
   nativeBuildInputs = [ cmake ];
