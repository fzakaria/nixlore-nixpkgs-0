From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wildcard: 0.3.3 -> 0.3.5
Date: Sun, 28 Jun 2026 09:57:30 +0000
Message-ID: <536247.patch.6b274bd43bf4@nixpkgs.nixlore.dev>
In-Reply-To: <536247@nixpkgs.nixlore.dev>
References: <536247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536247/commits/6b274bd43bf4d47ec05d0eb3e0c65b753c8edc49
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.gnome.org/World/Wildcard/-/compare/v0.3.3...v0.3.5
---
 pkgs/by-name/wi/wildcard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wi/wildcard/package.nix b/pkgs/by-name/wi/wildcard/package.nix
index 3f7591026262..a0090667ce72 100644
--- a/pkgs/by-name/wi/wildcard/package.nix
+++ b/pkgs/by-name/wi/wildcard/package.nix
@@ -16,21 +16,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wildcard";
-  version = "0.3.3";
+  version = "0.3.5";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "Wildcard";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jOv0l1vnfDePWF7SAbsBFipPAONliPdc47xj79BJ+rc=";
+    hash = "sha256-8e3UWJ6PGhwvo/AB89VgkBfgsaNVa4g6hT9vBTmKlZQ=";
   };
 
   strictDeps = true;
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-eUT3K7DJk0U4GZ/oqvMAGUjTctcDMaRdsjq1sD+fitg=";
+    hash = "sha256-hoJsXoPmp0A6oIV1Rm7eXI2U2OIGrStmKzDdPQtI41A=";
     name = "wildcard-${finalAttrs.version}";
   };
 
