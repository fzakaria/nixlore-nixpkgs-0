From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] botan3: 3.9.0 -> 3.10.0
Date: Fri, 07 Nov 2025 01:25:25 +0000
Message-ID: <459323.patch.789000bb6bc6@nixpkgs.nixlore.dev>
In-Reply-To: <459323@nixpkgs.nixlore.dev>
References: <459323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459323/commits/789000bb6bc683459411cd6ae035093044b16de3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/botan3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/botan3/package.nix b/pkgs/by-name/bo/botan3/package.nix
index 04fdafff9153..d08cb13e30b9 100644
--- a/pkgs/by-name/bo/botan3/package.nix
+++ b/pkgs/by-name/bo/botan3/package.nix
@@ -52,7 +52,7 @@ let
       '';
 in
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.9.0";
+  version = "3.10.0";
   pname = "botan";
 
   __structuredAttrs = true;
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "http://botan.randombit.net/releases/Botan-${finalAttrs.version}.tar.xz";
-    hash = "sha256-jD8oS1jd1C6OQ+n6hqcSnYfqfD93aoDT2mPsIHIrCIM=";
+    hash = "sha256-/eGUI29tVDTxNuoKBif2zJ0mr4uW6fHhx9jILNkPTyQ=";
   };
 
   nativeBuildInputs = [
