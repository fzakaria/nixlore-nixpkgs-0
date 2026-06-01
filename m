From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpu_features: 0.10.1 -> 0.11.0
Date: Mon, 01 Jun 2026 15:51:00 +0000
Message-ID: <526761.patch.e40f906161d3@nixpkgs.nixlore.dev>
In-Reply-To: <526761@nixpkgs.nixlore.dev>
References: <526761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526761/commits/e40f906161d30ac8c43e713357c3743580ac5634
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpu_features/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cpu_features/package.nix b/pkgs/by-name/cp/cpu_features/package.nix
index 16cf0b301c36..6146ac5435ad 100644
--- a/pkgs/by-name/cp/cpu_features/package.nix
+++ b/pkgs/by-name/cp/cpu_features/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpu_features";
-  version = "0.10.1";
+  version = "0.11.0";
 
   outputs = [
     "out"
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "google";
     repo = "cpu_features";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-IBJc1sHHh4G3oTzQm1RAHHahsEECC+BDl14DHJ8M1Ys=";
+    hash = "sha256-TrC1WMLAhko57rAyDCiAC/IJ0unAqVhyjkh7gKibyi4=";
   };
 
   nativeBuildInputs = [ cmake ];
