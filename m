From: "Felix Rath" <felixm.rath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.13.0 -> 2.14.0
Date: Sat, 31 Oct 2026 19:06:00 +0000
Message-ID: <581499.patch.6fe10e2cfd68@nixpkgs.nixlore.dev>
In-Reply-To: <581499@nixpkgs.nixlore.dev>
References: <581499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581499/commits/6fe10e2cfd6875e414ee9e0327749a3786ba31db
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/clockworklabs/spacetimedb/compare/v2.13.0...v2.14.0
---
 pkgs/by-name/sp/spacetimedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 1acefa61e9b1..dc59f954189f 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -17,16 +17,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.13.0";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-doQDxT9pj4W+rw3Mz6xJE0xh8g9cd3LRJKy/0Y6QYys=";
+    hash = "sha256-il2Andaf/W9vubdzz6t5Ify4AaRdbxUO3IMBzvVXPlU=";
   };
 
-  cargoHash = "sha256-buuclAd+sA8mS1Wy9XVuNROl36/FxICvicAWk8by91c=";
+  cargoHash = "sha256-unC24Hmu/sNWv8eeELYxRXo+EZyTerkzuhRS6Cp6Prk=";
 
   postPatch = ''
     substituteInPlace crates/cli/src/schema_extract/tests.rs \
