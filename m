From: "Albin Parou" <nixpkgs@parou.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] diesel-cli: 2.3.14 -> 2.4.0
Date: Wed, 02 Dec 2026 15:25:47 +0000
Message-ID: <596670.patch.6b343e08f437@nixpkgs.nixlore.dev>
In-Reply-To: <596670@nixpkgs.nixlore.dev>
References: <596670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596670/commits/6b343e08f437db7189af4522fb851e9fe0fbbf4b
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diesel-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index be2ab21c668f..0901ee42e834 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -27,15 +27,15 @@ assert lib.assertMsg (lib.elem true [
 
 rustPlatform.buildRustPackage rec {
   pname = "diesel-cli";
-  version = "2.3.14";
+  version = "2.4.0";
 
   src = fetchCrate {
     inherit version;
     crateName = "diesel_cli";
-    hash = "sha256-kf1vVtcgDnO5jK3kpEcfaokBfeWxrHd8vKPMkVY5MHs=";
+    hash = "sha256-YG+bQAvMtGa38JguEbsT8N4B2rxkk5NXGVOBxDTgvQw=";
   };
 
-  cargoHash = "sha256-u+8QUz0o73BYvzx3n/ZbHr0OExPfJNWLhLe1cu59LPs=";
+  cargoHash = "sha256-VR1T7/kwE35WpF2EjV+jitE/xv78nJfGsYKy48bpsh8=";
 
   nativeBuildInputs = [
     installShellFiles
