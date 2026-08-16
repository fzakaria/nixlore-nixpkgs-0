From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cornucopia: 1.0.0 -> 1.0.1
Date: Sun, 16 Aug 2026 07:04:24 +0000
Message-ID: <553237.patch.cf616a015580@nixpkgs.nixlore.dev>
In-Reply-To: <553237@nixpkgs.nixlore.dev>
References: <553237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553237/commits/cf616a015580b5d935696d674b348ffbcdf03453
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cornucopia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cornucopia/package.nix b/pkgs/by-name/co/cornucopia/package.nix
index 93c77909ee39..31a0fbca9087 100644
--- a/pkgs/by-name/co/cornucopia/package.nix
+++ b/pkgs/by-name/co/cornucopia/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cornucopia";
-  version = "1.0.0";
+  version = "1.0.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cornucopia-rs";
     repo = "cornucopia";
     tag = "cornucopia-v${finalAttrs.version}";
-    hash = "sha256-qlhdBI8XadU2dMbBEGRzWbZMdCkzt5u5ywfcvuIEYC8=";
+    hash = "sha256-dmIodvHxnSgjLXFIzP6Oo2e/EOqkuT3JjMKZn0ka200=";
   };
 
-  cargoHash = "sha256-Tm951lRd53Mzw9UwpDHQ11KRhk0Mj/XaGXcKqSE43cM=";
+  cargoHash = "sha256-kuxjjCNrjbmlbB6sCa9NHCV5ooC1SwqbasIe0Igottc=";
 
   cargoBuildFlags = [ "--package=cornucopia" ];
 
