From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] defmt-print: 1.1.0 -> 1.2.0
Date: Sat, 24 Oct 2026 18:07:29 +0000
Message-ID: <578416.patch.667776fadfbb@nixpkgs.nixlore.dev>
In-Reply-To: <578416@nixpkgs.nixlore.dev>
References: <578416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578416/commits/667776fadfbbf2f40280b520117457d2d84f6bec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defmt-print/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/defmt-print/package.nix b/pkgs/by-name/de/defmt-print/package.nix
index e9b311fb683a..30e63d624a7a 100644
--- a/pkgs/by-name/de/defmt-print/package.nix
+++ b/pkgs/by-name/de/defmt-print/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "defmt-print";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "knurling-rs";
     repo = "defmt";
     tag = "defmt-print-v${finalAttrs.version}";
-    hash = "sha256-owG78NHFy7A+fZnnnY1GplAXvDyc++WO9t8dAGyQP6s=";
+    hash = "sha256-t6i7u4ET3QNo6rhxNhEhZmIpQGitq+baqwvR/Lp4wTs=";
   };
 
-  cargoHash = "sha256-hgPX5HkVfSK4FHCnFFYuG4KdzjUrbta6LQa+8rK8TuA=";
+  cargoHash = "sha256-qOGPkTRrk+NPPoztsaYi5LZQ56xSdnChTLESLo1XCP8=";
 
   cargoBuildFlags = [
     "--bin"
