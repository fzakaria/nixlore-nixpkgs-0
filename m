From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nsgenbind: 0.8 -> 0.9
Date: Tue, 30 Sep 2025 00:51:15 +0000
Message-ID: <447354.patch.62c270449638@nixpkgs.nixlore.dev>
In-Reply-To: <447354@nixpkgs.nixlore.dev>
References: <447354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447354/commits/62c27044963829bac8a13cd74941053eb8d12fce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ns/nsgenbind/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nsgenbind/package.nix b/pkgs/by-name/ns/nsgenbind/package.nix
index 572228dba46a..fd56a343ac63 100644
--- a/pkgs/by-name/ns/nsgenbind/package.nix
+++ b/pkgs/by-name/ns/nsgenbind/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nsgenbind";
-  version = "0.8";
+  version = "0.9";
 
   src = fetchurl {
     url = "http://download.netsurf-browser.org/libs/releases/nsgenbind-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-TY1TrQAK2nEncjZeanPrj8XOl1hK+chlrFsmohh/HLM=";
+    hash = "sha256-Iyzg9my8LD7tYoiuJt4sVnu/u8Adiw9vxsHBZJ1LOF0=";
   };
 
   nativeBuildInputs = [
