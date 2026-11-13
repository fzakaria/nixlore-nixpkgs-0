From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gex: 0.6.7 -> 0.6.8
Date: Fri, 13 Nov 2026 12:32:50 +0000
Message-ID: <587650.patch.3b7a564af42b@nixpkgs.nixlore.dev>
In-Reply-To: <587650@nixpkgs.nixlore.dev>
References: <587650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587650/commits/3b7a564af42b500fcd97dfc492575fc098d6b2d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gex/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gex/package.nix b/pkgs/by-name/ge/gex/package.nix
index 54fb668d63cc..d414aacfa123 100644
--- a/pkgs/by-name/ge/gex/package.nix
+++ b/pkgs/by-name/ge/gex/package.nix
@@ -11,13 +11,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gex";
-  version = "0.6.7";
+  version = "0.6.8";
 
   src = fetchFromCodeberg {
     owner = "Piturnah";
     repo = "gex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L8AHJ7h2lNx04nJ//2DjH3CdnuQGMqcta0+XzJjRNb4=";
+    hash = "sha256-UMLWZuAQq0mJKbHzxwpcZA3xhg7MVwPGeVXnwwqX8pM=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     LIBGIT2_NO_VENDOR = 1;
   };
 
-  cargoHash = "sha256-FdxBYDgDxpZqqYzjX+lWP+uP2jUD3Y5Rzyx+JasAgIY=";
+  cargoHash = "sha256-GiZfSshLDsKW7ZhMuADCW+CV862asrzxpgUXtWX/pV4=";
 
   meta = {
     description = "Git Explorer: cross-platform git workflow improvement tool inspired by Magit";
