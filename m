From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] m1n1: 2.0.0 -> 2.0.1
Date: Wed, 25 Nov 2026 10:08:02 +0000
Message-ID: <592968.patch.e7641cdb4161@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/e7641cdb416131d6b0e5c9444820ba3b4c05431f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AsahiLinux/m1n1/releases/tag/v2.0.1
(cherry picked from commit 46731cbd8b0c79a558959c82a344bcbc5d2b7e04)
---
 pkgs/by-name/m1/m1n1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 7639597f1e72..e136fc83e3a0 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "m1n1";
-  version = "2.0.0";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "AsahiLinux";
     repo = "m1n1";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h+gRa1Msdbb7CCYWo2Wo5Q1MwPfIXBBBpdAGWLbRDdk=";
+    hash = "sha256-gDRCgDEOl87EbbZh0QMOQHPgY2YZSpLFgNsg8XzRuMk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
