From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcaselector: 2.5.3 -> 2.6.1
Date: Mon, 10 Nov 2025 23:47:45 +0000
Message-ID: <460504.patch.e144048f6062@nixpkgs.nixlore.dev>
In-Reply-To: <460504@nixpkgs.nixlore.dev>
References: <460504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460504/commits/e144048f6062d707e9c595fff755f20d73371f40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcaselector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcaselector/package.nix b/pkgs/by-name/mc/mcaselector/package.nix
index 9336f0c26d22..a8b30c70ee17 100644
--- a/pkgs/by-name/mc/mcaselector/package.nix
+++ b/pkgs/by-name/mc/mcaselector/package.nix
@@ -13,11 +13,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mcaselector";
-  version = "2.5.3";
+  version = "2.6.1";
 
   src = fetchurl {
     url = "https://github.com/Querz/mcaselector/releases/download/${finalAttrs.version}/mcaselector-${finalAttrs.version}.jar";
-    hash = "sha256-PQCXwtEK+Tq1cRJDkzlQ43dhdQ3J+bd8x/ymvsfIfdA=";
+    hash = "sha256-yDTXD0CKjCi2DuJHmMuypeAY3sm3tJOmu2OWt4p+czM=";
   };
 
   dontUnpack = true;
