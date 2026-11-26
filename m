From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] btfdump: remove unused function args
Date: Thu, 26 Nov 2026 15:35:44 +0000
Message-ID: <593692.patch.94943958e387@nixpkgs.nixlore.dev>
In-Reply-To: <593692@nixpkgs.nixlore.dev>
References: <593692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593692/commits/94943958e3871de39153a894afa6bac623ff30aa
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btfdump/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/bt/btfdump/package.nix b/pkgs/by-name/bt/btfdump/package.nix
index 892e95a8acc3..89c3b78593b9 100644
--- a/pkgs/by-name/bt/btfdump/package.nix
+++ b/pkgs/by-name/bt/btfdump/package.nix
@@ -1,12 +1,7 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchCrate,
-  cargo-hack,
-  rustc,
-  zlib,
-  libxml2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
