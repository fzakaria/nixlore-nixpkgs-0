From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoscan: 0.3.2 -> 0.3.6
Date: Sat, 24 Oct 2026 18:36:01 +0000
Message-ID: <578425.patch.80b6734d4d78@nixpkgs.nixlore.dev>
In-Reply-To: <578425@nixpkgs.nixlore.dev>
References: <578425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578425/commits/80b6734d4d78ed518e812d4ac42975b2b356aa25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protoscan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protoscan/package.nix b/pkgs/by-name/pr/protoscan/package.nix
index 5a3fd3a7ccfb..eaff9bd7ac27 100644
--- a/pkgs/by-name/pr/protoscan/package.nix
+++ b/pkgs/by-name/pr/protoscan/package.nix
@@ -12,17 +12,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "protoscan";
-  version = "0.3.2";
+  version = "0.3.6";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "douzebis";
     repo = "prototools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wNeO5GUz0XkUpdiIGp4xWXf7Ol2pmfnqspCbeTAKmKs=";
+    hash = "sha256-PTOmgGRMhMrss2HBwgLp7ub7uNVncNVkT63W+7wqk3U=";
   };
 
-  cargoHash = "sha256-4F/ZRjvaFPTJALcRZ0j8bMwIRAaTTghf4fCbx2+6z3M=";
+  cargoHash = "sha256-aHobnBJJWsMem2oehd8pNwlrXHdjnY/it20mGK9+N2s=";
 
   cargoBuildFlags = [
     "-p"
