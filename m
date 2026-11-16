From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-update: 22.1.1 -> 22.1.5
Date: Mon, 16 Nov 2026 00:41:46 +0000
Message-ID: <588821.patch.d789a00444a4@nixpkgs.nixlore.dev>
In-Reply-To: <588821@nixpkgs.nixlore.dev>
References: <588821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588821/commits/d789a00444a4f5e04e1730a5bd6580739bdcc9cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-update/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index 2d4b957224c2..26edaa0a2928 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -16,14 +16,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-update";
-  version = "22.1.1";
+  version = "22.1.5";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-aq6l2tDWwvARdRgFJ1dTrWnh4XSy8uM32GdACVtzjQ8=";
+    hash = "sha256-sPrbBxmF2Wqv1iwx/KSm62Rmp9dRBFJD4ROdCF2hhjI=";
   };
 
-  cargoHash = "sha256-3OfxeVPWd2v0/A2945/MZgwTBpEcfH3ql1oMVTsjNBY=";
+  cargoHash = "sha256-NF+IFEmjVPYrY71UvE7kmce5wdaxJohnvLe8IjjbXmY=";
 
   nativeBuildInputs = [
     cmake
