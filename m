From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfcraft: 0.19.0 -> 0.20.0
Date: Wed, 11 Nov 2026 09:48:04 +0000
Message-ID: <586649.patch.48c4f4003992@nixpkgs.nixlore.dev>
In-Reply-To: <586649@nixpkgs.nixlore.dev>
References: <586649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586649/commits/48c4f4003992cb31c47997862b047cb4fe615715
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdfcraft/package.nix b/pkgs/by-name/pd/pdfcraft/package.nix
index 99a75f86bae6..3c0b488185f4 100644
--- a/pkgs/by-name/pd/pdfcraft/package.nix
+++ b/pkgs/by-name/pd/pdfcraft/package.nix
@@ -35,16 +35,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pdfcraft";
-  version = "0.19.0";
+  version = "0.20.0";
 
   src = fetchFromGitHub {
     owner = "storytold";
     repo = "pdfcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mqlS1JXzw6lQRyPY4EiCNocpiVnQWgsw9n93XESmxpo=";
+    hash = "sha256-jaWcKhwOLygHFawczt/zkf4ypaVfdB2jV88DfhcqDxM=";
   };
 
-  cargoHash = "sha256-VHPrDEntypGEyeCg1VcIlZ6NRQQw+kXAn+bXJZvnMmI=";
+  cargoHash = "sha256-krSzN9lwsEADMm+qqM9Ah2DM3LItAg5G2u/CX/iPnvw=";
 
   # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
   postPatch = ''
