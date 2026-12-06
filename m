From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] cargo-update: 22.1.5 -> 22.1.6
Date: Sun, 06 Dec 2026 17:29:01 +0000
Message-ID: <598381.patch.83a96ef5f134@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/83a96ef5f13464d04f36b094fe388b49cfa44322
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-update/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-update/package.nix b/pkgs/by-name/ca/cargo-update/package.nix
index c803d3301a33..5639d7749ac6 100644
--- a/pkgs/by-name/ca/cargo-update/package.nix
+++ b/pkgs/by-name/ca/cargo-update/package.nix
@@ -16,14 +16,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-update";
-  version = "22.1.5";
+  version = "22.1.6";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-sPrbBxmF2Wqv1iwx/KSm62Rmp9dRBFJD4ROdCF2hhjI=";
+    hash = "sha256-lLjCWMSB3snlQ3YZuNiJkpbXEyP8tdF/J5B7/dljRr4=";
   };
 
-  cargoHash = "sha256-NF+IFEmjVPYrY71UvE7kmce5wdaxJohnvLe8IjjbXmY=";
+  cargoHash = "sha256-+f6k1I2rlE6mfIEislvEkWNrJp8KDHlXxTbT1ri39S0=";
 
   nativeBuildInputs = [
     cmake
