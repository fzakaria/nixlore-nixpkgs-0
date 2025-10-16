From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/17] Remove unneeded buildInputs and references
Date: Thu, 16 Oct 2025 01:24:56 +0000
Message-ID: <452440.patch.a7057cbea9d0@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/a7057cbea9d005be0fa7a389e5d2997dfa66fe2b
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vintagestory-server/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
index 1785e15cf917..9abf3651b2e1 100644
--- a/pkgs/by-name/vi/vintagestory-server/package.nix
+++ b/pkgs/by-name/vi/vintagestory-server/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  autoPatchelfHook,
   dotnet-runtime_8,
   makeWrapper,
 }:
@@ -17,13 +16,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    autoPatchelfHook
     makeWrapper
   ];
-  buildInputs = [
-    stdenv.cc.cc.lib
-    dotnet-runtime_8
-  ];
 
   sourceRoot = ".";
 
