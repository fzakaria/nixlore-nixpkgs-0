From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sunsetr: 0.12.7 -> 0.12.8
Date: Sat, 05 Dec 2026 18:54:36 +0000
Message-ID: <598059.patch.179977189d00@nixpkgs.nixlore.dev>
In-Reply-To: <598059@nixpkgs.nixlore.dev>
References: <598059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598059/commits/179977189d0019e58daf1aae426b45011caabd8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sunsetr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sunsetr/package.nix b/pkgs/by-name/su/sunsetr/package.nix
index 14d7711cbbe7..2f6b8ca6d812 100644
--- a/pkgs/by-name/su/sunsetr/package.nix
+++ b/pkgs/by-name/su/sunsetr/package.nix
@@ -6,16 +6,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sunsetr";
-  version = "0.12.7";
+  version = "0.12.8";
 
   src = fetchFromGitHub {
     owner = "psi4j";
     repo = "sunsetr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vO19mzFvj4LsiqcsnuQVnuE/H+eljD1WwyMXAOIRiLg=";
+    hash = "sha256-8ITdVfsRjbrS6vjBcvxQQfmpWckq0atcXzzU1nJIaVM=";
   };
 
-  cargoHash = "sha256-pSIG9a8n3ErsR0W9W6ZI6tZCgC8KruiTdtjFBy1Jl6U=";
+  cargoHash = "sha256-Qj8waQ3rBPB92ffCSXZ4qgJhVoeSb1qofYs8OrnUHyI=";
 
   checkFlags = [
     "--skip=config::tests::test_geo_toml_exists_before_config_creation"
