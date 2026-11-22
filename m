From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] npiet: 1.3f -> 1.3g
Date: Sun, 22 Nov 2026 14:11:13 +0000
Message-ID: <591744.patch.5050a356eeb3@nixpkgs.nixlore.dev>
In-Reply-To: <591744@nixpkgs.nixlore.dev>
References: <591744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591744/commits/5050a356eeb3e0cd9cafedbdb85fb93fbd0c57a5
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npiet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
index 9899a4db55fb..3fb83f5abc01 100644
--- a/pkgs/by-name/np/npiet/package.nix
+++ b/pkgs/by-name/np/npiet/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "npiet";
-  version = "1.3f";
+  version = "1.3g";
 
   src = fetchurl {
     url = "https://www.bertnase.de/npiet/npiet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Le2FYGKr1zWZ6F4edozmvGC6LbItx9aptidj3KBLhVo=";
+    hash = "sha256-Tcs8l4z3sklJmguRc7nBe780X6AtZLZsKW7K6qElYDA=";
   };
 
   buildInputs = [
