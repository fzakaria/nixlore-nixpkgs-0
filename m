From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] to-html: 0.2.0 -> 0.2.1
Date: Tue, 01 Sep 2026 09:02:56 +0000
Message-ID: <558726.patch.cab42625e4d8@nixpkgs.nixlore.dev>
In-Reply-To: <558726@nixpkgs.nixlore.dev>
References: <558726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558726/commits/cab42625e4d878ad94fcff47d01cdcbb79962f45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/to-html/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/to-html/package.nix b/pkgs/by-name/to/to-html/package.nix
index 96c6e0002dbb..27242de492ce 100644
--- a/pkgs/by-name/to/to-html/package.nix
+++ b/pkgs/by-name/to/to-html/package.nix
@@ -9,17 +9,17 @@
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
-  version = "0.2.0";
+  version = "0.2.1";
   pname = "to-html";
 
   src = fetchFromGitHub {
     owner = "Aloso";
     repo = "to-html";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6gmctDk4zQgH0tyjVfUAFj6kGEe+0B44vEnQIyC7l9k=";
+    hash = "sha256-n20bKczitsyUeIBsHK5FGqbBOxXFZZHBYlpjQ7Yg+UM=";
   };
 
-  cargoHash = "sha256-r/gd8yjR7xgI0n7u+NvaoAD6ZHrGPoQ6RVnQlhYsCbI=";
+  cargoHash = "sha256-oGYNegMdG9C4TkqqEy7sXYcE+fmRP9lZBEu8IygGRgY=";
 
   # Requires external resources
   doCheck = false;
