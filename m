From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anyzig: 2026_10_23 -> 2026_11_03
Date: Thu, 05 Nov 2026 13:24:01 +0000
Message-ID: <583612.patch.1c12621625f9@nixpkgs.nixlore.dev>
In-Reply-To: <583612@nixpkgs.nixlore.dev>
References: <583612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583612/commits/1c12621625f9910643739f8ce0f60b3be245ee4c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/marler8997/anyzig/releases/tag/v2026_11_03
Diff: https://github.com/marler8997/anyzig/compare/v2026_10_23...v2026_11_03
---
 pkgs/by-name/an/anyzig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anyzig/package.nix b/pkgs/by-name/an/anyzig/package.nix
index c4f5c2d27b6f..27a400e048b1 100644
--- a/pkgs/by-name/an/anyzig/package.nix
+++ b/pkgs/by-name/an/anyzig/package.nix
@@ -12,7 +12,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "anyzig";
-  version = "2026_10_23";
+  version = "2026_11_03";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "marler8997";
     repo = "anyzig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aB3XGcyCQStxY2KDFxhcfmG5EzaBCBQ1AzkMPmRQ39s=";
+    hash = "sha256-ripM/SMZNvfRcQyq5hM+kcQH3yQik1WVmACAWhOK/eE=";
   };
 
   nativeBuildInputs = [ zig ];
