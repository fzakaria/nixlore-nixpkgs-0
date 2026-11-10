From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] falco: 0.45.1 -> 0.45.2
Date: Tue, 10 Nov 2026 10:27:13 +0000
Message-ID: <586032.patch.b6a2bf10bf8c@nixpkgs.nixlore.dev>
In-Reply-To: <586032@nixpkgs.nixlore.dev>
References: <586032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586032/commits/b6a2bf10bf8c3ae98d5f8f2e4b626b0d6883ba7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/falco/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/falco/package.nix b/pkgs/by-name/fa/falco/package.nix
index 9b28054933ba..56fb58eba0ba 100644
--- a/pkgs/by-name/fa/falco/package.nix
+++ b/pkgs/by-name/fa/falco/package.nix
@@ -52,7 +52,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "falco";
-  version = "0.45.1";
+  version = "0.45.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "falcosecurity";
     repo = "falco";
     tag = finalAttrs.version;
-    hash = "sha256-zLuNFJc82bfu8um+hWVss+rp46RgMeig52ykbNz4UXM=";
+    hash = "sha256-+W4mF1vV5A5VHCwzuipeCweMnJAjYqYgZWqRgsBB0Bg=";
   };
 
   postPatch = ''
