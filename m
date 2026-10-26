From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: 4.8.3 -> 4.8.4
Date: Mon, 26 Oct 2026 01:41:19 +0000
Message-ID: <579041.patch.62adf4758ec7@nixpkgs.nixlore.dev>
In-Reply-To: <579041@nixpkgs.nixlore.dev>
References: <579041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579041/commits/62adf4758ec70252e90c7a8a7aec542adc6a860d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ct/ctranslate2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index 1039c266e0d9..fe70f6421ae1 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -52,7 +52,7 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
-  version = "4.8.3";
+  version = "4.8.4";
 
   __strutcturedAttrs = true;
   strictDeps = true;
@@ -62,7 +62,7 @@ stdenv'.mkDerivation (finalAttrs: {
     repo = "CTranslate2";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ZuZshOtTbAajs3+KRWvpXCFtH+v4FWjwlH9FeANgLDI=";
+    hash = "sha256-CwLl+M/36+2Azk6xxm7h62rz89qM5sXJKATUsDezeKQ=";
   };
 
   patches = [
