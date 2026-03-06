From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsign: 0.7 -> 0.9.1
Date: Fri, 06 Mar 2026 18:30:17 +0000
Message-ID: <497309.patch.16353ce676e7@nixpkgs.nixlore.dev>
In-Reply-To: <497309@nixpkgs.nixlore.dev>
References: <497309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497309/commits/16353ce676e7502370997f45ef8c6f28664ca9e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index fb76fb5a4982..0faf71afbff2 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -13,13 +13,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "zsign";
-  version = "0.7";
+  version = "0.9.1";
 
   src = fetchFromGitHub {
     owner = "zhlynn";
     repo = "zsign";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CAG9ewROyIGN5VOZbs0X1W88HdZ3H1sxaRJ7JpDbw3o=";
+    hash = "sha256-Atbe+icPJdfH3V/QZBTwm3I5k/aeASiCminZNks461w=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/build/${platformName}";
