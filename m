From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kssd: 2.21 -> 2.21-unstable-2024-05-27
Date: Wed, 23 Jul 2025 16:19:15 +0000
Message-ID: <427787.patch.15d269c660be@nixpkgs.nixlore.dev>
In-Reply-To: <427787@nixpkgs.nixlore.dev>
References: <427787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427787/commits/15d269c660be51327127780bd2821d75345a2495
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/kssd/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ks/kssd/package.nix b/pkgs/by-name/ks/kssd/package.nix
index 4e9fd39e4e7b..158a5dbace64 100644
--- a/pkgs/by-name/ks/kssd/package.nix
+++ b/pkgs/by-name/ks/kssd/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "kssd";
-  version = "2.21";
+  version = "2.21-unstable-2024-05-27";
 
   src = fetchFromGitHub {
     owner = "yhg926";
     repo = "public_kssd";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-D/s1jL2oKE0rSdRMVljskYFsw5UPOv1L95Of+K+e17w=";
+    rev = "ce96b66dddc2d6c1ce611ad84cdf4c7ba62b4aa5";
+    hash = "sha256-qafPyDl+pDfnJ7S6mHBHht2OcQEQeV2kQM+ir5LTGFA=";
   };
 
   patches = [
@@ -47,12 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "K-mer substring space decomposition";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     homepage = "https://github.com/yhg926/public_kssd";
-    maintainers = with maintainers; [ unode ];
-    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ unode ];
+    platforms = lib.platforms.linux;
     mainProgram = "kssd";
   };
 })
