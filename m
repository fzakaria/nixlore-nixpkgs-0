From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ravedude: 0.2.2 -> 0.3.0
Date: Wed, 02 Dec 2026 02:41:39 +0000
Message-ID: <596383.patch.2095a60f4562@nixpkgs.nixlore.dev>
In-Reply-To: <596383@nixpkgs.nixlore.dev>
References: <596383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596383/commits/2095a60f45624718a08895c841885245f9b3026e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/ravedude/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ravedude/package.nix b/pkgs/by-name/ra/ravedude/package.nix
index 163c9f1db92a..d5ea3ad00944 100644
--- a/pkgs/by-name/ra/ravedude/package.nix
+++ b/pkgs/by-name/ra/ravedude/package.nix
@@ -14,14 +14,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ravedude";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Ar2oQx7dKKfzkM3FMcJXiPHxNa0KcMRht38q+NgowfU=";
+    hash = "sha256-GIcZaGQHvI1/l2w3Utvc7jNGUTnDfOwpN5XHq7RyDHw=";
   };
 
-  cargoHash = "sha256-ME9egPOMTv/nEsmuxI+gJ6Tqa1Vqc/enlPttHXfTdBg=";
+  cargoHash = "sha256-Md4RCi2MMIiCFYhr5WmIUPG7i4EIUbYzHtPtyASe2Bw=";
 
   nativeBuildInputs = [
     pkg-config
