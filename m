From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsflash: 6.0.1 -> 6.0.2
Date: Sun, 15 Nov 2026 18:43:43 +0000
Message-ID: <588698.patch.cc83109140d8@nixpkgs.nixlore.dev>
In-Reply-To: <588698@nixpkgs.nixlore.dev>
References: <588698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588698/commits/cc83109140d8cde987e003dcf6b7d414256fa48f
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newsflash/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix
index 85ccfc9f9ecc..0d9b0912f0b9 100644
--- a/pkgs/by-name/ne/newsflash/package.nix
+++ b/pkgs/by-name/ne/newsflash/package.nix
@@ -29,18 +29,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newsflash";
-  version = "6.0.1";
+  version = "6.0.2";
 
   src = fetchFromGitLab {
     owner = "news-flash";
     repo = "news_flash_gtk";
     tag = "v.${finalAttrs.version}";
-    hash = "sha256-M7zPuJyIfjykYlVLmgCildjWmN2T8k4RMNzVQ7oit1g=";
+    hash = "sha256-9Q8XI8LvvpYk6Pt6hrvCPH9WB75jSix6la6AqImiJwY=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-y6lp3gXapHxWJK41P61jULHxe/MtoYGk2db2tBKM8sw=";
+    hash = "sha256-zDP4NLJillL1DplAs0v6pxcdTh2cVLgFPCugyH5OEsA=";
   };
 
   postPatch = ''
