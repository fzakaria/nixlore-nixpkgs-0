From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] link-grammar: 5.13.0 -> 5.13.2
Date: Thu, 05 Nov 2026 08:12:46 +0000
Message-ID: <583510.patch.2118e64f87ac@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/2118e64f87ac88591eea854a6f8d224bbd08d1fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/link-grammar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/link-grammar/package.nix b/pkgs/by-name/li/link-grammar/package.nix
index ab5d87c6f85d..d72a3f3f9555 100644
--- a/pkgs/by-name/li/link-grammar/package.nix
+++ b/pkgs/by-name/li/link-grammar/package.nix
@@ -16,7 +16,7 @@ let
 
   link-grammar = stdenv.mkDerivation (finalAttrs: {
     pname = "link-grammar";
-    version = "5.13.0";
+    version = "5.13.2";
 
     outputs = [
       "bin"
@@ -27,7 +27,7 @@ let
 
     src = fetchurl {
       url = "https://www.gnucash.org/link-grammar/downloads/${finalAttrs.version}/link-grammar-${finalAttrs.version}.tar.gz";
-      hash = "sha256-5qDJBd+xdfNZefA1CgzzxnyzimgZ2fK3PGhN/nKpQd8=";
+      hash = "sha256-NvbIC25fJCDjiYgT8e/bxxHOruyapYRlKevLDGdHsl4=";
     };
 
     nativeBuildInputs = [
