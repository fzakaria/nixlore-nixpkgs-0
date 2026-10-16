From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] versatiles: 5.1.0 -> 5.4.0
Date: Fri, 16 Oct 2026 13:33:44 +0000
Message-ID: <574844.patch.4b3dfe9dad95@nixpkgs.nixlore.dev>
In-Reply-To: <574844@nixpkgs.nixlore.dev>
References: <574844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574844/commits/4b3dfe9dad958b02ddb4838217f4652cadd2ce30
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/versatiles-org/versatiles-rs/releases/tag/v5.2.0
- https://github.com/versatiles-org/versatiles-rs/releases/tag/v5.3.0
- https://github.com/versatiles-org/versatiles-rs/releases/tag/v5.4.0
---
 pkgs/by-name/ve/versatiles/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/versatiles/package.nix b/pkgs/by-name/ve/versatiles/package.nix
index 4cd5d9513916..9a14ea31b416 100644
--- a/pkgs/by-name/ve/versatiles/package.nix
+++ b/pkgs/by-name/ve/versatiles/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "versatiles";
-  version = "5.1.0";
+  version = "5.4.0";
 
   src = fetchFromGitHub {
     owner = "versatiles-org";
     repo = "versatiles-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M7HGsrmE6sg4wTjl97+7lRE8/jf45svfvdSc1WMC1yI=";
+    hash = "sha256-4PgwyLIQteBgt2PAG1Aav5CZxtTHc2Y/qM95cWd9YvA=";
   };
 
-  cargoHash = "sha256-gwY8cgc+conuYElgSlGj7Rcdi8MBWcVPuzlSOPT5ByI=";
+  cargoHash = "sha256-VsinNDQguSnJVO7NkaKQiXFhSVX4qenuP8gv5rlQ4GY=";
 
   nativeBuildInputs = [
     pkg-config
