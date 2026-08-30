From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cavif: 1.6.0 -> 1.8.0
Date: Sun, 30 Aug 2026 16:06:21 +0000
Message-ID: <558093.patch.f480ac8730d0@nixpkgs.nixlore.dev>
In-Reply-To: <558093@nixpkgs.nixlore.dev>
References: <558093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558093/commits/f480ac8730d0c3b6538891525c9824f86fd1f075
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cavif/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cavif/package.nix b/pkgs/by-name/ca/cavif/package.nix
index e34ca888f022..8522c3f3f2e8 100644
--- a/pkgs/by-name/ca/cavif/package.nix
+++ b/pkgs/by-name/ca/cavif/package.nix
@@ -11,14 +11,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cavif";
-  version = "1.6.0";
+  version = "1.8.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-F2b03x+jklgxa3VcRA3y0wuK7AQ2LJtCEvCa6eFeG3w=";
+    hash = "sha256-+qtNX5zxMQSugCxxCdgTABfOlTQ3KUTbAr4xKahGkO4=";
   };
 
-  cargoHash = "sha256-x/0Kgf8oWjL6m2/8ol32EJpKkWSgBRbdCTay6KYrtzg=";
+  cargoHash = "sha256-o5SEeEcMYSdMbDVGeSiVyp4S6eRQkuTAn9FURAJa3LU=";
 
   nativeBuildInputs = [ nasm ];
 
