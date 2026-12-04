From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: 3.14.1 -> 3.14.2
Date: Fri, 04 Dec 2026 17:58:49 +0000
Message-ID: <597593.patch.0dc8fc9a6ce8@nixpkgs.nixlore.dev>
In-Reply-To: <597593@nixpkgs.nixlore.dev>
References: <597593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597593/commits/0dc8fc9a6ce8785e5acebf856493470af03b5e18
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index d5381d48abc7..586a10aca8b2 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  version = "3.14.1";
+  version = "3.14.2";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -76,7 +76,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-uLZKzNnpNdPDOf//c5Wa3rqqs6N/BILhR7qByDqFBaA=";
+    outputHash = "sha256-3VANm9FM2h73ki4kpL9GrWl/vb0RUgF+fTXWv8j9B8M=";
 
     buildCommand = ''
       mkdir source
