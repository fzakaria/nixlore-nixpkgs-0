From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ouch: 0.8.1 -> 0.8.3
Date: Mon, 21 Sep 2026 08:30:41 +0000
Message-ID: <565456.patch.e4e0d81d199b@nixpkgs.nixlore.dev>
In-Reply-To: <565456@nixpkgs.nixlore.dev>
References: <565456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565456/commits/e4e0d81d199bb584269c36a9b7c3562aef78da72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
index 005ccb829ba5..505acee8948b 100644
--- a/pkgs/by-name/ou/ouch/package.nix
+++ b/pkgs/by-name/ou/ouch/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ouch";
-  version = "0.8.1";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "ouch-org";
     repo = "ouch";
     rev = finalAttrs.version;
-    hash = "sha256-fxBalMi5xdLNBnd5VIdAYDIjbSBrOPrmpKlKW1DmbxQ=";
+    hash = "sha256-dQK+kfTsh+w0Ul7RGkkIUKEsgfRNpyKUt94YcUAx8r8=";
   };
 
-  cargoHash = "sha256-kYef8Xsi1gO0V2yXHiTkPi2rFjECw3jjhADSMhhu5zg=";
+  cargoHash = "sha256-k9wSfxKH499eH1jY5HfSlsmjGtK45VPs9scdA6J50bk=";
 
   nativeBuildInputs = [
     cmake
