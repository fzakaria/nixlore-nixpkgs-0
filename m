From: "Max Dexheimer" <maxdexh03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bisect-rustc: 0.6.11 -> 0.6.12
Date: Thu, 08 Oct 2026 19:19:08 +0000
Message-ID: <571832.patch.82842a9e79e5@nixpkgs.nixlore.dev>
In-Reply-To: <571832@nixpkgs.nixlore.dev>
References: <571832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571832/commits/82842a9e79e5537b2d0074e30ce8476d7235af5e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b8277231771e0c3508b24a0bd5d5b3b8f7267235)
---
 pkgs/by-name/ca/cargo-bisect-rustc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bisect-rustc/package.nix b/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
index c78bd30d6d76..79b425167ee0 100644
--- a/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
+++ b/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
@@ -13,13 +13,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bisect-rustc";
-  version = "0.6.11";
+  version = "0.6.12";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "cargo-bisect-rustc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uyIdQn9EQnjBAHBPqvphaKg2KRufveOXOiHEKk0fTGQ=";
+    hash = "sha256-egNp51aBzFvfGGugvUkrtAtFZY+uuX2ICweLRw9xwbM=";
   };
 
   patches =
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-WSO5LvdJkAorSwsICz9NAWKNM7x4aeNvhGLhJSO6Vi8=";
+  cargoHash = "sha256-kJ/mLHBrp67U5RkVZrkCyFjWLLwHvuLTCSxDmG1n9l0=";
 
   checkFlags = [
     "--skip=test_github" # requires internet
