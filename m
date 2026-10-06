From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boilr: 1.10.1 -> 1.11.0
Date: Tue, 06 Oct 2026 21:05:24 +0000
Message-ID: <571052.patch.dc06444d7fad@nixpkgs.nixlore.dev>
In-Reply-To: <571052@nixpkgs.nixlore.dev>
References: <571052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571052/commits/dc06444d7fadff6ef3331ffc21d201c9e7ab4cdc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boilr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/boilr/package.nix b/pkgs/by-name/bo/boilr/package.nix
index 67b84d482e35..593df260fd54 100644
--- a/pkgs/by-name/bo/boilr/package.nix
+++ b/pkgs/by-name/bo/boilr/package.nix
@@ -39,16 +39,16 @@ let
 in
 rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
   pname = "BoilR";
-  version = "1.10.1";
+  version = "1.11.0";
 
   src = fetchFromGitHub {
     owner = "PhilipK";
     repo = "BoilR";
     tag = "v.${version}";
-    hash = "sha256-1//4P/Elx/bScyU9iAIc5ToNHSda1RapVnmv0KVklC0=";
+    hash = "sha256-rCzcycoglUMd6j2Bnnt30nBsKGfGI48OlhQHX8v3xDI=";
   };
 
-  cargoHash = "sha256-jclZq45yeOJ9F/tnJ9KhLAvkREER45qB08n0md0SHn0=";
+  cargoHash = "sha256-nDvHCW1LRMN9cSpOEFxrfl6Zwii5s9D1cpC2vLUSB8g=";
 
   nativeBuildInputs = [
     perl
