From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ticcutils: 0.15 -> 0.36
Date: Wed, 08 Oct 2025 18:49:09 +0000
Message-ID: <450024.patch.866d1fec81b3@nixpkgs.nixlore.dev>
In-Reply-To: <450024@nixpkgs.nixlore.dev>
References: <450024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450024/commits/866d1fec81b33ab43104dc5e122e34cc115f2498
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add icu dependency (now required).
---
 pkgs/by-name/ti/ticcutils/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/ticcutils/package.nix b/pkgs/by-name/ti/ticcutils/package.nix
index 341ea6fe6a4b..25b2c031e57c 100644
--- a/pkgs/by-name/ti/ticcutils/package.nix
+++ b/pkgs/by-name/ti/ticcutils/package.nix
@@ -8,6 +8,7 @@
   pkg-config,
   autoconf-archive,
   libxml2,
+  icu,
   zlib,
   bzip2,
   libtar,
@@ -17,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ticcutils";
-  version = "0.15";
+  version = "0.36";
 
   src = fetchFromGitHub {
     owner = "LanguageMachines";
     repo = "ticcutils";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1+Plo2yZyDJWn/Yk4pawQGzwdx2UBfER9ZYAYLgYGh0=";
+    hash = "sha256-iehbLpVdcJ9PPI4iwUweZjsD+r1dNFoOr38W53JpGdU=";
   };
 
   nativeBuildInputs = [
@@ -35,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtool
     autoconf-archive
     libxml2
+    icu
     # optional:
     zlib
     bzip2
