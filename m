From: "Lisanna Dettwyler" <lisanna.dettwyler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] iml: use https for sources
Date: Wed, 04 Mar 2026 13:15:28 +0000
Message-ID: <496560.patch.66c6f11c5492@nixpkgs.nixlore.dev>
In-Reply-To: <496560@nixpkgs.nixlore.dev>
References: <496560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496560/commits/66c6f11c5492625ee49dcad6ae51e12407baab0c
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lisanna Dettwyler <lisanna.dettwyler@gmail.com>
---
 pkgs/by-name/im/iml/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/im/iml/package.nix b/pkgs/by-name/im/iml/package.nix
index 16531a4c5e4c..1a8c2511d7b7 100644
--- a/pkgs/by-name/im/iml/package.nix
+++ b/pkgs/by-name/im/iml/package.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "iml";
   version = "1.0.5";
   src = fetchurl {
-    url = "http://www.cs.uwaterloo.ca/~astorjoh/iml-${finalAttrs.version}.tar.bz2";
+    url = "https://www.cs.uwaterloo.ca/~astorjoh/iml-${finalAttrs.version}.tar.bz2";
     sha256 = "0akwhhz9b40bz6lrfxpamp7r7wkk48p455qbn04mfnl9a1l6db8x";
   };
   buildInputs = [
