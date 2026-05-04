From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uutils-tar: 0-unstable-2026-04-23 -> 0-unstable-2026-05-01
Date: Mon, 04 May 2026 20:52:01 +0000
Message-ID: <516632.patch.95805051b852@nixpkgs.nixlore.dev>
In-Reply-To: <516632@nixpkgs.nixlore.dev>
References: <516632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516632/commits/95805051b852ce476a6c30e86597e5b7996b0284
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-tar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uu/uutils-tar/package.nix b/pkgs/by-name/uu/uutils-tar/package.nix
index e1402c412c81..c26027e18826 100644
--- a/pkgs/by-name/uu/uutils-tar/package.nix
+++ b/pkgs/by-name/uu/uutils-tar/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uutils-tar";
-  version = "0-unstable-2026-04-23";
+  version = "0-unstable-2026-05-01";
 
   src = fetchFromGitHub {
     owner = "uutils";
     repo = "tar";
-    rev = "f6b4dc4f2f8fba1f264889a3cb139a16e1d135b1";
-    hash = "sha256-LnNbfBoCwPpyPVNeE4s3gxHzMVJJ8konB6+KsD6dU8M=";
+    rev = "1afcb449283cb1987a69a01c4c784bb3623e3550";
+    hash = "sha256-Xitb3OGRSJQUZ6yiQLH7TE9UvKpClXrQGdLLDnE1/gg=";
   };
 
-  cargoHash = "sha256-WVtJAH5JYwoiMekUSiG0uhHqlXPTFYCB0TNQOcMbGkE=";
+  cargoHash = "sha256-P0KPKriD4cWidWOApHWGIb80rCg5yk5Vub0IAyz5VUs=";
 
   cargoBuildFlags = [ "--workspace" ];
 
