From: "Karl Beecken" <karl@beecken.berlin>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] rathole: 0.5.0-unstable-2024-06-06 -> 0.5.0-unstable-2025-07-29
Date: Sun, 01 Feb 2026 07:41:28 +0000
Message-ID: <485860.patch.262133d9337b@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/262133d9337b7a11410742bdca330cdbaf8f9b75
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rathole/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rathole/package.nix b/pkgs/by-name/ra/rathole/package.nix
index 303a5b6c5484..85785368ffb1 100644
--- a/pkgs/by-name/ra/rathole/package.nix
+++ b/pkgs/by-name/ra/rathole/package.nix
@@ -11,12 +11,12 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "rathole";
-  version = "0.5.0-unstable-2024-06-06";
+  version = "0.5.0-unstable-2025-07-29";
 
   src = fetchFromGitHub {
-    owner = "rapiz1";
+    owner = "rathole-org";
     repo = "rathole";
-    rev = "be14d124a22e298d12d92e56ef4fec0e51517998";
+    rev = "5a9dd6d939744859af322aeff7fd60f7483a68bc";
     hash = "sha256-C0/G4JOZ4pTAvcKZhRHsGvlLlwAyWBQ0rMScLvaLSuA=";
   };
 
@@ -67,7 +67,7 @@ rustPlatform.buildRustPackage rec {
 
   meta = {
     description = "Reverse proxy for NAT traversal";
-    homepage = "https://github.com/rapiz1/rathole";
+    homepage = "https://github.com/rathole-org/rathole";
     license = lib.licenses.asl20;
     mainProgram = "rathole";
     maintainers = with lib.maintainers; [
