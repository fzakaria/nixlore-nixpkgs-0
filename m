From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vicinae: 0.30.1 -> 0.31.0
Date: Mon, 07 Dec 2026 05:27:09 +0000
Message-ID: <598612.patch.a352de4383ae@nixpkgs.nixlore.dev>
In-Reply-To: <598612@nixpkgs.nixlore.dev>
References: <598612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598612/commits/a352de4383aeeba244d5c660b22db3b28df50668
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vicinae/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index fc03a37a46a3..407286c7f709 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -29,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.30.1";
+  version = "0.31.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,17 +38,17 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6dPa7KCpssLJIDUW1Q/92g8eIIKu/tdgzn7PXDrzCzc=";
+    hash = "sha256-jHNaaLmInwosZzGK4J62c1xuKQOQX4VG7Qlz4iU7iX4=";
   };
 
   apiDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/src/typescript/api";
-    hash = "sha256-4FEaBDJK9abcgz+vptuL4wQ8zhp+wpLbbR4Y79BVhEg=";
+    hash = "sha256-G6r9YyAINw+KUSGa5IpWLr5MKGn7aeGjHmwt8aZtKUE=";
   };
 
   extensionManagerDeps = fetchNpmDeps {
     src = "${finalAttrs.src}/src/typescript/extension-manager";
-    hash = "sha256-pEgqFgvdz7Bcc+LznCI+KlD1XEfUuWFWjS24MJ7sx3k=";
+    hash = "sha256-lQw8Cvlbm3lZjY/VGMGu/pZ9IVn4c+CJ+IPeXSAHMK8=";
   };
 
   # Ported from upstream
