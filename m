From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinygltf: 3.0.1 -> 3.1.0
Date: Tue, 10 Nov 2026 04:27:35 +0000
Message-ID: <585910.patch.39b640e34520@nixpkgs.nixlore.dev>
In-Reply-To: <585910@nixpkgs.nixlore.dev>
References: <585910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585910/commits/39b640e34520bde623bc2b1ac9d28e2b2c6084b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tinygltf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/tinygltf/package.nix b/pkgs/by-name/ti/tinygltf/package.nix
index 00271dcff0a4..ea4ea2d151d2 100644
--- a/pkgs/by-name/ti/tinygltf/package.nix
+++ b/pkgs/by-name/ti/tinygltf/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tinygltf";
-  version = "3.0.1";
+  version = "3.1.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "syoyo";
     repo = "tinygltf";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZBKtqZMumaSiFBdc8ZYolryOutYQ/WP0JAxuoBf0eMg=";
+    hash = "sha256-zuFQob+N5Zk0/ZHZJA6nUAh45zaBR8g9dlrxwoOL26Q=";
   };
 
   nativeBuildInputs = [
