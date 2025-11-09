From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tparted: 2025-10-31 -> 2025-11-02
Date: Sun, 09 Nov 2025 02:42:16 +0000
Message-ID: <459946.patch.11f38c7de13c@nixpkgs.nixlore.dev>
In-Reply-To: <459946@nixpkgs.nixlore.dev>
References: <459946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459946/commits/11f38c7de13c4c35585f3be49d82e9a265457ff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tparted/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tparted/package.nix b/pkgs/by-name/tp/tparted/package.nix
index e2d8f8f56ea8..1ecae7f957c8 100644
--- a/pkgs/by-name/tp/tparted/package.nix
+++ b/pkgs/by-name/tp/tparted/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tparted";
-  version = "2025-10-31";
+  version = "2025-11-02";
 
   src = fetchurl {
     url = "https://github.com/Kagamma/tparted/releases/download/${finalAttrs.version}/linux_x86-64_tparted_${finalAttrs.version}.tar.gz";
-    hash = "sha256-uBuYZUiQB/RnAXRNqwkz87rYjBanqiJBbRFAPSmEmnw=";
+    hash = "sha256-dVVNr8VL8SP2gCdysbE28QgKWGOzfGoIdVIzJRxRp9M=";
   };
 
   nativeBuildInputs = [
