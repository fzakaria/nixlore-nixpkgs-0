From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bashdb: 5.2-1.1.2-unstable-2025-06-07 -> 5.2-1.2.0
Date: Sat, 28 Feb 2026 11:29:53 +0000
Message-ID: <495171.patch.f7d2534ce5d5@nixpkgs.nixlore.dev>
In-Reply-To: <495171@nixpkgs.nixlore.dev>
References: <495171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495171/commits/f7d2534ce5d594a0bb11d536e0971e88a1d1b341
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashdb/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ba/bashdb/package.nix b/pkgs/by-name/ba/bashdb/package.nix
index 9ec2e3c06cdb..9f2f7dc41c0a 100644
--- a/pkgs/by-name/ba/bashdb/package.nix
+++ b/pkgs/by-name/ba/bashdb/package.nix
@@ -13,15 +13,15 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bashdb";
-  version = "5.2-1.1.2-unstable-2025-06-07";
+  version = "5.2-1.2.0";
 
   src = fetchFromGitHub {
     owner = "Trepan-Debuggers";
     repo = "bashdb";
-    rev = "7d0f9751e04fa54f48f0ab4be32ecb8030a4315d";
-    sha256 = "sha256-fwxmlFC66Lv+zD632s9a44I9IEQ/82caKnQ44pdVes4=";
+    tag = finalAttrs.version;
+    sha256 = "sha256-cbrBRP/NT3pUwT9KPpS3DxzrDhY2PGmLO/l+jKAbI68=";
   };
 
   patches = [
@@ -62,4 +62,4 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.unix;
   };
-}
+})
