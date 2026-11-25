From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diesel-cli: 2.3.14 -> 2.4.1
Date: Wed, 25 Nov 2026 08:38:13 +0000
Message-ID: <592931.patch.8e20e80f511f@nixpkgs.nixlore.dev>
In-Reply-To: <592931@nixpkgs.nixlore.dev>
References: <592931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592931/commits/8e20e80f511fab12e9ffa8a0f0a3597c4b9e019d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index be2ab21c668f..1e2c0e6418d6 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -27,15 +27,15 @@ assert lib.assertMsg (lib.elem true [
 
 rustPlatform.buildRustPackage rec {
   pname = "diesel-cli";
-  version = "2.3.14";
+  version = "2.4.1";
 
   src = fetchCrate {
     inherit version;
     crateName = "diesel_cli";
-    hash = "sha256-kf1vVtcgDnO5jK3kpEcfaokBfeWxrHd8vKPMkVY5MHs=";
+    hash = "sha256-lxXdIEiNevjIwhtp/7JsPC58ZaWMOLkjBfmmj+rIh50=";
   };
 
-  cargoHash = "sha256-u+8QUz0o73BYvzx3n/ZbHr0OExPfJNWLhLe1cu59LPs=";
+  cargoHash = "sha256-9lV7uk3X/NkowRcMb0ukXDWDvdKB5G/C9Q0YVgtlKsI=";
 
   nativeBuildInputs = [
     installShellFiles
