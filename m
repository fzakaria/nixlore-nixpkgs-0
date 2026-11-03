From: "Chris Hofstaedtler" <chris.hofstaedtler@deduktiva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdns-recursor: 5.4.6 -> 5.4.9
Date: Tue, 03 Nov 2026 14:45:09 +0000
Message-ID: <582706.patch.7a8f207adefb@nixpkgs.nixlore.dev>
In-Reply-To: <582706@nixpkgs.nixlore.dev>
References: <582706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582706/commits/7a8f207adefbebd4034b85f860f701b46a17dd18
X-GitHub-Login: zeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://doc.powerdns.com/recursor/changelog/5.4.html#change-5.4.9
---
 pkgs/by-name/pd/pdns-recursor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index b7225a31d243..2f715593fec2 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -20,17 +20,17 @@
 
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
     inherit (finalAttrs) pname version src;
     sourceRoot = "pdns-recursor-${finalAttrs.version}/rec-rust-lib/rust";
-    hash = "sha256-uHcUCVtlVFAgi/rPD1lYlN81p7gcIXvHutKXYMVddv4=";
+    hash = "sha256-Q7R+2mehLNwbfL4cNnakH7rkb5iYOc12CU0OAZpK1jc=";
   };
 
   cargoRoot = "rec-rust-lib/rust";
