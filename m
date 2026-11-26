From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ripwire: 0.6.10 -> 0.7.0
Date: Thu, 26 Nov 2026 19:34:34 +0000
Message-ID: <593782.patch.27ad6af47776@nixpkgs.nixlore.dev>
In-Reply-To: <593782@nixpkgs.nixlore.dev>
References: <593782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593782/commits/27ad6af477766067d5c020721b2e537ac38fa38e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ripwire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ri/ripwire/package.nix b/pkgs/by-name/ri/ripwire/package.nix
index 1ef11c9041ee..02cd5fe094fe 100644
--- a/pkgs/by-name/ri/ripwire/package.nix
+++ b/pkgs/by-name/ri/ripwire/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ripwire";
-  version = "0.6.10";
+  version = "0.7.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "redhat-et";
     repo = "ripwire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vvOEqwRIgXM/HeoDsCnvdxH+h2zvAokjuHxl7z2ET/w=";
+    hash = "sha256-rY2LW3/n0IwRe+biRW1JFbMPk7qseVF8VGxFBDLyBTA=";
   };
 
   # Unvendor tree-sitter
