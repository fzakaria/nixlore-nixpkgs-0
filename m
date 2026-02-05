From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] genemichaels: 0.14.0 -> 0.15.1
Date: Thu, 05 Feb 2026 16:52:04 +0000
Message-ID: <487343.patch.929aff226016@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/929aff2260163c96fb9b99c1dc3f4896b7bc6d98
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genemichaels/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index d4a21c60f686..0874bf628abe 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "genemichaels";
-  version = "0.14.0";
+  version = "0.15.1";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-F9IhXq8bXs7jbsTuUJT8O7N793l0TGT0ok+RO7Lwyys=";
+    hash = "sha256-JB5i7n4S5WWgd71wapjypscyAEcR8rJJV2o7/eJErn8=";
   };
 
-  cargoHash = "sha256-IbyeLIjHyD4NDmKEcL33VWy9l2Y88NTz5/GeacA8Big=";
+  cargoHash = "sha256-TGopXxvapSfvVQcP8vGz2yrawIjvwAMaN9h5NBKQQoA=";
 
   passthru.updateScript = nix-update-script { };
 
