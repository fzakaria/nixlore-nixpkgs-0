From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omp: 19.4.1 -> 19.4.2
Date: Thu, 03 Dec 2026 23:39:41 +0000
Message-ID: <597262.patch.70beeebf5ca8@nixpkgs.nixlore.dev>
In-Reply-To: <597262@nixpkgs.nixlore.dev>
References: <597262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597262/commits/70beeebf5ca8a515bce9e55f1b69586a2ad2e1d5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/can1357/oh-my-pi/compare/v19.4.1...v19.4.2

Changelog: https://github.com/can1357/oh-my-pi/releases/tag/v19.4.2
---
 pkgs/by-name/om/omp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omp/package.nix b/pkgs/by-name/om/omp/package.nix
index 29f27526cffb..49b51b58a6e8 100644
--- a/pkgs/by-name/om/omp/package.nix
+++ b/pkgs/by-name/om/omp/package.nix
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "omp";
-  version = "19.4.1";
+  version = "19.4.2";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -40,12 +40,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "can1357";
     repo = "oh-my-pi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qHSJ/E+g46RNafmNv9QDN5SNwlPurzaixMNGwdXHu6o=";
+    hash = "sha256-Q3+qqkPIFocl3t+lATfQNow+a2taqCfbS94/mvfJq/0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-xG3VKhdFoCMwLifueQyV90XKnF9VOcTzsNtU4VlHxhc=";
+    hash = "sha256-C8yECMhRdonJFBnLSWYYTYdMzwqHILfCiu9al9u1IbU=";
   };
 
   postPatch = ''
