From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octorus: 0.7.3 -> 0.7.4
Date: Sun, 22 Nov 2026 14:56:26 +0000
Message-ID: <591757.patch.36a57fc89ce7@nixpkgs.nixlore.dev>
In-Reply-To: <591757@nixpkgs.nixlore.dev>
References: <591757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591757/commits/36a57fc89ce702e0804eb62142345c2e4539aab2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octorus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/octorus/package.nix b/pkgs/by-name/oc/octorus/package.nix
index d260230d9cbf..2a2e3fae2ce9 100644
--- a/pkgs/by-name/oc/octorus/package.nix
+++ b/pkgs/by-name/oc/octorus/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "octorus";
-  version = "0.7.3";
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "ushironoko";
     repo = "octorus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VsrF7w+NgfJqlNC0BxoC0ti5f6YTd2CLk5HgtjK0xL0=";
+    hash = "sha256-xxbsLeQYrFC1tJMFSQeRasLtHgaRx/i010rmzse58+8=";
   };
 
-  cargoHash = "sha256-epAMROmX0Kgp5SEDCTLy55bF7ArWzhgq8Phhk/2PINY=";
+  cargoHash = "sha256-UcemyPEh991EW4Uuvoxdp1jpuL3DEosRnugGoECdATA=";
 
   nativeBuildInputs = [
     makeWrapper
