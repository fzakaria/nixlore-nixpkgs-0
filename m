From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.digital-dance: 1.1.3-unstable-2026-06-12 -> 1.1.3-unstable-2026-06-22
Date: Tue, 23 Jun 2026 03:36:46 +0000
Message-ID: <534455.patch.8522e068e409@nixpkgs.nixlore.dev>
In-Reply-To: <534455@nixpkgs.nixlore.dev>
References: <534455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534455/commits/8522e068e40927f528c622f5c42ca689af2f5ffa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/digital-dance.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/digital-dance.nix b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
index e5ce1af962b3..7a502dc9f249 100644
--- a/pkgs/by-name/it/itgmania/themes/digital-dance.nix
+++ b/pkgs/by-name/it/itgmania/themes/digital-dance.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "digital-dance";
-  version = "1.1.3-unstable-2026-06-12";
+  version = "1.1.3-unstable-2026-06-22";
 
   src = fetchFromCodeberg {
     owner = "JNero";
     repo = "Digital-Dance-ITGMania";
-    rev = "d4456108422cb36e12dcc1bc227acc66b85d0395";
-    hash = "sha256-2bcI9Lh5xNfqtRbYxsmi+8LJMyQ6hUOw2OLuGQFBftE=";
+    rev = "14d3d31a4f79f1557e3515de41a7907130d7b163";
+    hash = "sha256-e/lOhwI+Q4sMn0EL5sPMhCaxoN6eOLVLBs7bMOPJUxY=";
   };
 
   postInstall = ''
