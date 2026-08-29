From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmldoc: 1.9.23 -> 1.9.24
Date: Sat, 29 Aug 2026 20:08:21 +0000
Message-ID: <557808.patch.b4d2eaeeaf6f@nixpkgs.nixlore.dev>
In-Reply-To: <557808@nixpkgs.nixlore.dev>
References: <557808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557808/commits/b4d2eaeeaf6fc432dcb92a1dffb28b3c9721489c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmldoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htmldoc/package.nix b/pkgs/by-name/ht/htmldoc/package.nix
index b74418ac0184..ef0f8e694705 100644
--- a/pkgs/by-name/ht/htmldoc/package.nix
+++ b/pkgs/by-name/ht/htmldoc/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "htmldoc";
-  version = "1.9.23";
+  version = "1.9.24";
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "htmldoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GUJ5qNqNfjkzZMNGMj/w53wso6X1WOooJNE6drKqHks=";
+    hash = "sha256-pgJJunh/Tt5lJ2uueut/rlX5KZyadNR5PMTE0kZWHPM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
