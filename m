From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tranquil-pds: 0.9.1 -> 0.10.0
Date: Tue, 08 Dec 2026 16:17:32 +0000
Message-ID: <599471.patch.176eb45cef50@nixpkgs.nixlore.dev>
In-Reply-To: <599471@nixpkgs.nixlore.dev>
References: <599471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599471/commits/176eb45cef502443563466dacd3fdcb01f70203f
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tangled.org/tranquil.farm/tranquil-pds/blob/main/CHANGELOG.md#0100
---
 pkgs/by-name/tr/tranquil-pds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tranquil-pds/package.nix b/pkgs/by-name/tr/tranquil-pds/package.nix
index ca2372ef95e0..1405393c106f 100644
--- a/pkgs/by-name/tr/tranquil-pds/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds/package.nix
@@ -12,15 +12,15 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tranquil-pds";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromTangled {
     did = "did:plc:jj6ajj6duxnlthwtnob4qyuv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G+8jFPbBzXLE40sC8oxfSUVU1T8aFlb6GJJ+nGvs1iY=";
+    hash = "sha256-awh86cu/Ujvi6iQOswgen4H3AeY37KZjvkgXz7nj1P0=";
   };
 
-  cargoHash = "sha256-MHnKgrT30Wi4B+nlm8i0EVm++zK3Q1lZtExYNP2vsFU=";
+  cargoHash = "sha256-G+RjtGBoG9lYFarNEcVFY8i1E7+lQUKRMpWpfNzIkIU=";
 
   __structuredAttrs = true;
 
