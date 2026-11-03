From: "Chris Hofstaedtler" <chris.hofstaedtler@deduktiva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: 5.4.6 -> 5.4.9
Date: Tue, 03 Nov 2026 21:22:18 +0000
Message-ID: <582831.patch.766f501c04fb@nixpkgs.nixlore.dev>
In-Reply-To: <582831@nixpkgs.nixlore.dev>
References: <582831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582831/commits/766f501c04fb2bd039d9fe526635b71397306bea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://doc.powerdns.com/recursor/changelog/5.4.html#change-5.4.9
(cherry picked from commit 7a8f207adefbebd4034b85f860f701b46a17dd18)
---
 pkgs/by-name/pd/pdns-recursor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index 4035f38ed338..ed07ecd03c3e 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -21,17 +21,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdns-recursor";
-  version = "5.4.6";
+  version = "5.4.9";
 
   src = fetchurl {
     url = "https://downloads.powerdns.com/releases/pdns-recursor-${finalAttrs.version}.tar.xz";
-    hash = "sha256-DUyf6+b5TaCu1+Bex7ZUkE+9YindU79ge2P6cHuSNoo=";
+    hash = "sha256-Zv6r2G4y1fs45QZk55lC9kut63Iy197FvD2iaLTjgf8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     sourceRoot = "pdns-recursor-${finalAttrs.version}/rec-rust-lib/rust";
-    hash = "sha256-uHcUCVtlVFAgi/rPD1lYlN81p7gcIXvHutKXYMVddv4=";
+    hash = "sha256-Q7R+2mehLNwbfL4cNnakH7rkb5iYOc12CU0OAZpK1jc=";
   };
 
   cargoRoot = "rec-rust-lib/rust";
