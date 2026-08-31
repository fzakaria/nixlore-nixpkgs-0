From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: 4.8.1 -> 4.8.2
Date: Mon, 31 Aug 2026 20:48:41 +0000
Message-ID: <558541.patch.27be0de059b8@nixpkgs.nixlore.dev>
In-Reply-To: <558541@nixpkgs.nixlore.dev>
References: <558541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558541/commits/27be0de059b8354a5ebb387a628cbdc206367a23
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenNMT/CTranslate2/blob/v4.8.2/CHANGELOG.md
---
 pkgs/by-name/ct/ctranslate2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index d358e713798e..2dc1f3494512 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -52,7 +52,7 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
-  version = "4.8.1";
+  version = "4.8.2";
 
   __strutcturedAttrs = true;
   strictDeps = true;
@@ -62,7 +62,7 @@ stdenv'.mkDerivation (finalAttrs: {
     repo = "CTranslate2";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-cchwv+esysn/0v6RqD5zp306HfzOjjlCxH5usLETXs0=";
+    hash = "sha256-OuN7GTfzqsALu8Qgx7GNERlyCq3cTxhpZo8UA/yDekw=";
   };
 
   # Fix CMake 4 compatibility
