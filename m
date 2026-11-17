From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genemichaels: 0.13.0 -> 0.14.0
Date: Tue, 17 Nov 2026 09:02:50 +0000
Message-ID: <589412.patch.f37c14c672e8@nixpkgs.nixlore.dev>
In-Reply-To: <589412@nixpkgs.nixlore.dev>
References: <589412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589412/commits/f37c14c672e8faca442c8f773853fcdafd9315ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genemichaels/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/genemichaels/package.nix b/pkgs/by-name/ge/genemichaels/package.nix
index 3abe6b7398c1..d4a21c60f686 100644
--- a/pkgs/by-name/ge/genemichaels/package.nix
+++ b/pkgs/by-name/ge/genemichaels/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "genemichaels";
-  version = "0.13.0";
+  version = "0.14.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-7+Hb3rvfdX3CaTS3nz9iaCzQBPqNJ4Y7WeC+twkqGzk=";
+    hash = "sha256-F9IhXq8bXs7jbsTuUJT8O7N793l0TGT0ok+RO7Lwyys=";
   };
 
-  cargoHash = "sha256-OiDSRcmbt/Ns7moswJQcvprtIsV1VlOeV9MUeRnEIYY=";
+  cargoHash = "sha256-IbyeLIjHyD4NDmKEcL33VWy9l2Y88NTz5/GeacA8Big=";
 
   passthru.updateScript = nix-update-script { };
 
