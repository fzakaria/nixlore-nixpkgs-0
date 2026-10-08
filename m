From: "Max Dexheimer" <maxdexh03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-bisect-rustc: 0.6.11 -> 0.6.12
Date: Thu, 08 Oct 2026 18:13:42 +0000
Message-ID: <571815.patch.b8277231771e@nixpkgs.nixlore.dev>
In-Reply-To: <571815@nixpkgs.nixlore.dev>
References: <571815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571815/commits/b8277231771e0c3508b24a0bd5d5b3b8f7267235
X-GitHub-Login: maxdexh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bisect-rustc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bisect-rustc/package.nix b/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
index 01e38d1d5c27..01158a4d2eb5 100644
--- a/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
+++ b/pkgs/by-name/ca/cargo-bisect-rustc/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-bisect-rustc";
-  version = "0.6.11";
+  version = "0.6.12";
 
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rust-lang";
     repo = "cargo-bisect-rustc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uyIdQn9EQnjBAHBPqvphaKg2KRufveOXOiHEKk0fTGQ=";
+    hash = "sha256-egNp51aBzFvfGGugvUkrtAtFZY+uuX2ICweLRw9xwbM=";
   };
 
   patches =
@@ -47,7 +47,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  cargoHash = "sha256-WSO5LvdJkAorSwsICz9NAWKNM7x4aeNvhGLhJSO6Vi8=";
+  cargoHash = "sha256-kJ/mLHBrp67U5RkVZrkCyFjWLLwHvuLTCSxDmG1n9l0=";
 
   checkFlags = [
     "--skip=test_github" # requires internet
