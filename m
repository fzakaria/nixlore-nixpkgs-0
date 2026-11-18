From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topcoat-cli: 0.12.0 -> 0.12.1
Date: Wed, 18 Nov 2026 19:37:59 +0000
Message-ID: <590042.patch.a4b3693bfb7c@nixpkgs.nixlore.dev>
In-Reply-To: <590042@nixpkgs.nixlore.dev>
References: <590042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590042/commits/a4b3693bfb7ceb24cd2ae42a68da2e5fdd1c0e85
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topcoat-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topcoat-cli/package.nix b/pkgs/by-name/to/topcoat-cli/package.nix
index 9a3537637474..ee719c6b100e 100644
--- a/pkgs/by-name/to/topcoat-cli/package.nix
+++ b/pkgs/by-name/to/topcoat-cli/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topcoat-cli";
-  version = "0.12.0";
+  version = "0.12.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tokio-rs";
     repo = "topcoat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1hdoCBRelS6FZV5qv/zYV64MpovCeAK1G/XezVFFfqs=";
+    hash = "sha256-Ti6ucFYtH/zcN9xORM40jw7PaZgJX7GTlVuk6BFJz6Q=";
   };
 
-  cargoHash = "sha256-Dew2dgqeAOmnf0TkwRMMrdWuSS8o2KU05bb9O07C45E=";
+  cargoHash = "sha256-1J8lg7/yoH4nhOJ+tvHT45nIfeJAenmePjFuZDC9Tts=";
 
   cargoBuildFlags = [
     "-p"
