From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signify: change upstream to codeberg
Date: Mon, 21 Sep 2026 01:43:31 +0000
Message-ID: <565393.patch.2fc7b5f6e7c0@nixpkgs.nixlore.dev>
In-Reply-To: <565393@nixpkgs.nixlore.dev>
References: <565393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565393/commits/2fc7b5f6e7c0fa332bc501edb2073c853a7ecc14
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/si/signify/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/signify/package.nix b/pkgs/by-name/si/signify/package.nix
index 22c68623fbd5..47159490fd9a 100644
--- a/pkgs/by-name/si/signify/package.nix
+++ b/pkgs/by-name/si/signify/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   libbsd,
   pkg-config,
 }:
@@ -10,11 +10,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "signify";
   version = "32";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "aperezdc";
     repo = "signify";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-y2A+Szt451CmaWOc2Y2vBSwSgziJsSnTjNClbdyxG2U=";
+    hash = "sha256-y2A+Szt451CmaWOc2Y2vBSwSgziJsSnTjNClbdyxG2U=";
   };
 
   doCheck = true;
