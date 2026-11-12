From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-plugins: 1.0.5 -> 1.0.6
Date: Thu, 12 Nov 2026 18:12:14 +0000
Message-ID: <587295.patch.14586fdccb51@nixpkgs.nixlore.dev>
In-Reply-To: <587295@nixpkgs.nixlore.dev>
References: <587295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587295/commits/14586fdccb51d472182912d89929c9b01780079b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-plugins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-plugins/package.nix b/pkgs/by-name/md/mdbook-plugins/package.nix
index d24d96a37143..d7a26ecbf679 100644
--- a/pkgs/by-name/md/mdbook-plugins/package.nix
+++ b/pkgs/by-name/md/mdbook-plugins/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-plugins";
-  version = "1.0.5";
+  version = "1.0.6";
 
   src = fetchFromGitHub {
     owner = "RustForWeb";
     repo = "mdbook-plugins";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5JhiW2RnDcbMUkN/NJvGCA5zp3EfX8H/WxSNYuJcaQk=";
+    hash = "sha256-c+FonzFVv/+BNs0bYzFE62ii2dTBB7glSOi5Xji3nBk=";
   };
 
-  cargoHash = "sha256-PzgS70DOkQAynfR/7dykcXrIQ+OQpP0CUQAGvDe0kEU=";
+  cargoHash = "sha256-ppBy3ei8r6gxcsA8MziA0FYvRAt/6Rg7I/NX/6ejukg=";
 
   nativeBuildInputs = [
     pkg-config
