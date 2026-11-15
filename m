From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loco: 1.2.0 -> 1.4.0
Date: Sun, 15 Nov 2026 16:08:29 +0000
Message-ID: <588649.patch.2ab2803eefda@nixpkgs.nixlore.dev>
In-Reply-To: <588649@nixpkgs.nixlore.dev>
References: <588649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588649/commits/2ab2803eefdad8d944ddbff56bcd2471048ab605
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loco/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/loco/package.nix b/pkgs/by-name/lo/loco/package.nix
index 9cf9d7dd993f..964dfcd7868b 100644
--- a/pkgs/by-name/lo/loco/package.nix
+++ b/pkgs/by-name/lo/loco/package.nix
@@ -6,14 +6,14 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "loco";
-  version = "1.2.0";
+  version = "1.4.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-w82GwVnsmIwwiNcGA4RBu8lWzu6ZOn2VX7GlxUCAKVQ=";
+    hash = "sha256-ONXhvJMezkUjJovay7bsnv6MH5Y8O4olaWtJlDbPag8=";
   };
 
-  cargoHash = "sha256-ncHHwvGgDF2t1oE+uHfP0zyB9NBZMO4wtJZajeaxur0=";
+  cargoHash = "sha256-+JVbqToDdIvxio2j9lqep6YMJGh9KVC5jC+AlyhpNuU=";
 
   #Skip trycmd integration tests
   checkFlags = [
