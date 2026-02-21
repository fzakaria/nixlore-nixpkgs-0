From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.2.9 -> 2026.2.17
Date: Sat, 21 Feb 2026 12:19:40 +0000
Message-ID: <492747.patch.df47ab77999f@nixpkgs.nixlore.dev>
In-Reply-To: <492747@nixpkgs.nixlore.dev>
References: <492747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492747/commits/df47ab77999f123566f46862f2e4c74217b573aa
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index b193ccc874a8..a5160b778aa6 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.2.9";
+  version = "2026.2.17";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JIItmBm0T50688seBgNyDHmPDlhLG90C+UGo1519Hk8=";
+    hash = "sha256-bTgXj7+yISA4jY/66/cpJAt7SZ5qT7BrMxqmfsP2VWE=";
   };
 
-  cargoHash = "sha256-mW3bsGA7Bx/aoh0GIIUBJaMhGgYzN9zT/nT44ADEqoc=";
+  cargoHash = "sha256-PHqhre5jEl2Uj8KMt7jwptnIDEriVAM5kEVc1QMgrwM=";
 
   nativeBuildInputs = [
     installShellFiles
