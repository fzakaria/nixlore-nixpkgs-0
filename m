From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: 0.40.19 -> 0.40.21
Date: Sun, 06 Dec 2026 00:52:14 +0000
Message-ID: <598149.patch.a9cee089ef12@nixpkgs.nixlore.dev>
In-Reply-To: <598149@nixpkgs.nixlore.dev>
References: <598149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598149/commits/a9cee089ef12b87a885c0b5815cab8c9c2e0f5b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 797b058b1d08..9b962ee34f7b 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -112,12 +112,12 @@ let
   # vendored in-tree. Pre-stage the pin (tracks upstream's
   # `LLAMA_CPP_VERSION` file) so the FetchContent step uses our copy
   # instead of trying to clone over the network in the sandbox.
-  llamaCppVersion = "b12734";
+  llamaCppVersion = "b12973";
   llamaCppSrc = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
     tag = llamaCppVersion;
-    hash = "sha256-tC6rd5SBptt2OdWzX19V/Xr7PJVOWaUnRZEYphKAeLs=";
+    hash = "sha256-sgTY3x8G5wCiMdUd33k+OYpYAS4Z6Z3jnHBx0GTHZrc=";
   };
 
   wrapperOptions = [
@@ -153,7 +153,7 @@ let
 in
 goBuild (finalAttrs: {
   pname = "ollama";
-  version = "0.40.19";
+  version = "0.40.21";
 
   __structuredAttrs = true;
 
@@ -161,10 +161,10 @@ goBuild (finalAttrs: {
     owner = "ollama";
     repo = "ollama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XEucojPeaE1qTlswF4S6bupHVJq7rWeaGXEXFRtvIK0=";
+    hash = "sha256-Xz5NVnrMuJIWb5iMhsDB/66d2V4rzuiRJUI7nxVaznk=";
   };
 
-  vendorHash = "sha256-1mzJrZUHH2ouP6I+LVojHbft7No5AumqKZVq0I/Ubsg=";
+  vendorHash = "sha256-uve9hwFUf+AJC05tu8R5jii6llDGyEe3ZCxnnvede78=";
   proxyVendor = true;
 
   env =
