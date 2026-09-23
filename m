From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chafa: 1.18.2 -> 1.18.3
Date: Wed, 23 Sep 2026 19:16:08 +0000
Message-ID: <566294.patch.3255e393815e@nixpkgs.nixlore.dev>
In-Reply-To: <566294@nixpkgs.nixlore.dev>
References: <566294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566294/commits/3255e393815e0c7262612193026598f3aef8c407
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chafa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 2a145af02630..8112c3b06529 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -19,7 +19,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.18.2";
+  version = "1.18.3";
   pname = "chafa";
 
   __structuredAttrs = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "hpjansson";
     repo = "chafa";
     tag = finalAttrs.version;
-    hash = "sha256-M4TTLpaIV7H3aLj7/C7FHT0GNCxN9SRZ81FtxuWNzjo=";
+    hash = "sha256-lMpofiJ6Hhxqna5OMWAG4tp7i2O/RZcimyaZsYsGu+c=";
   };
 
   outputs = [
