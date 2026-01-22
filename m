From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skrooge: 25.10.0 -> 26.4.0
Date: Thu, 22 Jan 2026 01:10:06 +0000
Message-ID: <482499.patch.edc57bb97ceb@nixpkgs.nixlore.dev>
In-Reply-To: <482499@nixpkgs.nixlore.dev>
References: <482499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482499/commits/edc57bb97ceb6e7116d9ab9ef6cfad1fca973b2a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skrooge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skrooge/package.nix b/pkgs/by-name/sk/skrooge/package.nix
index 9bbdcffd80b0..c67ab2db467b 100644
--- a/pkgs/by-name/sk/skrooge/package.nix
+++ b/pkgs/by-name/sk/skrooge/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "skrooge";
-  version = "25.10.0";
+  version = "26.4.0";
 
   src = fetchurl {
     url = "mirror://kde/stable/skrooge/skrooge-${finalAttrs.version}.tar.xz";
-    hash = "sha256-kECWi5/q2reBOs9DrubOz5Vol3AkA7lXzOLtbgx2HlE=";
+    hash = "sha256-TkrFiXZUsp+sTt3bW1lrKqJvNvBI8Jo8R8x947SdjCI=";
   };
 
   nativeBuildInputs = with kdePackages; [
