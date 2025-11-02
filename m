From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tparted: 2025-10-10 -> 2025-10-31
Date: Sun, 02 Nov 2025 05:16:06 +0000
Message-ID: <457714.patch.f234302ec5a9@nixpkgs.nixlore.dev>
In-Reply-To: <457714@nixpkgs.nixlore.dev>
References: <457714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457714/commits/f234302ec5a95bf2ac69483a29fc0863bc2846cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tparted/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tp/tparted/package.nix b/pkgs/by-name/tp/tparted/package.nix
index 474f5d8d30ad..e2d8f8f56ea8 100644
--- a/pkgs/by-name/tp/tparted/package.nix
+++ b/pkgs/by-name/tp/tparted/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tparted";
-  version = "2025-10-10";
+  version = "2025-10-31";
 
   src = fetchurl {
     url = "https://github.com/Kagamma/tparted/releases/download/${finalAttrs.version}/linux_x86-64_tparted_${finalAttrs.version}.tar.gz";
-    hash = "sha256-eLeo+6AGUghrU5szkUFNcieQPA3D/D5pjZV4ZrINiGY=";
+    hash = "sha256-uBuYZUiQB/RnAXRNqwkz87rYjBanqiJBbRFAPSmEmnw=";
   };
 
   nativeBuildInputs = [
