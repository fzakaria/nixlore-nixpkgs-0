From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] m1n1: 2.0.0 -> 2.0.1
Date: Sat, 21 Nov 2026 19:38:24 +0000
Message-ID: <591436.patch.46731cbd8b0c@nixpkgs.nixlore.dev>
In-Reply-To: <591436@nixpkgs.nixlore.dev>
References: <591436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591436/commits/46731cbd8b0c79a558959c82a344bcbc5d2b7e04
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AsahiLinux/m1n1/releases/tag/v2.0.1
---
 pkgs/by-name/m1/m1n1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 5ae6f2d9abf6..f0a1a8261734 100644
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
