From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunsetr: 0.12.6 -> 0.12.7
Date: Wed, 25 Nov 2026 19:44:30 +0000
Message-ID: <593249.patch.daefd38697a8@nixpkgs.nixlore.dev>
In-Reply-To: <593249@nixpkgs.nixlore.dev>
References: <593249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593249/commits/daefd38697a85ac014ec966711a0754407f8846c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunsetr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
index c09eceb0cc68..14d7711cbbe7 100644
--- a/pkgs/by-name/su/sunsetr/package.nix
+++ b/pkgs/by-name/su/sunsetr/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sunsetr";
-  version = "0.12.6";
+  version = "0.12.7";
 
   src = fetchFromGitHub {
     owner = "psi4j";
     repo = "sunsetr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DHK+e//wlhMGiUk4Bq5Bb39ryk3YFzYif4ZWd8tmE9s=";
+    hash = "sha256-vO19mzFvj4LsiqcsnuQVnuE/H+eljD1WwyMXAOIRiLg=";
   };
 
-  cargoHash = "sha256-mgOGiPQjqHYczcv09Ha8iPEcsw4kDUP5MCmRj67NrCQ=";
+  cargoHash = "sha256-pSIG9a8n3ErsR0W9W6ZI6tZCgC8KruiTdtjFBy1Jl6U=";
 
   checkFlags = [
     "--skip=config::tests::test_geo_toml_exists_before_config_creation"
