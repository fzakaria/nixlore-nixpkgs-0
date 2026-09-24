From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-artifact: 0.19.0 -> 0.20.0
Date: Thu, 24 Sep 2026 16:37:16 +0000
Message-ID: <566572.patch.12f2ec522924@nixpkgs.nixlore.dev>
In-Reply-To: <566572@nixpkgs.nixlore.dev>
References: <566572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566572/commits/12f2ec522924dce6f20c55186e2f15889ff20810
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/radicle.norman.life/rad:z4VYyJ9KuwMNkXGQnmKuGPGKw3inv/tree/CHANGELOG.md
(cherry picked from commit 9bd9815347e3e22685c663e2501e7f0522b7317a)
---
 pkgs/by-name/ra/radicle-artifact/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-artifact/package.nix b/pkgs/by-name/ra/radicle-artifact/package.nix
index b1cfd2e7fe55..1e8a4ec25432 100644
--- a/pkgs/by-name/ra/radicle-artifact/package.nix
+++ b/pkgs/by-name/ra/radicle-artifact/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-artifact";
-  version = "0.19.0";
+  version = "0.20.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     seed = "radicle.norman.life";
     repo = "z4VYyJ9KuwMNkXGQnmKuGPGKw3inv";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-b+yi/Kqmtn1Lpnc7Vt1Od0DAx6cOahrru0+Lb6hbM10=";
+    hash = "sha256-tFsoWTgvGGooug6c0WsPJaSn+1HlaK0A2rH+NK+IwOM=";
   };
 
-  cargoHash = "sha256-EPDkr9qT5X8n3FO3v8RSpTl1Alz1zndu5RExN7gPXxk=";
+  cargoHash = "sha256-65oX65F0rDeYICL4XUUjS2mMaraBVX3MytBj25MKQv0=";
 
   nativeCheckInputs = [ gitMinimal ];
 
