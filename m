From: "nguyennguyenkhang2511" <theeasternfurry@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unciv: 4.17.6 -> 4.18.4
Date: Wed, 24 Sep 2025 14:59:13 +0000
Message-ID: <445813.patch.21c7e878e2ff@nixpkgs.nixlore.dev>
In-Reply-To: <445813@nixpkgs.nixlore.dev>
References: <445813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445813/commits/21c7e878e2ff87f807ea3d76a6068a2654eec0fb
X-GitHub-Login: theeasternfurry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unciv/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index 1fc8aeedb372..536e668f3612 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -11,7 +11,7 @@
   libXxf86vm,
 }:
 let
-  version = "4.17.6";
+  version = "4.18.4";
 
   desktopItem = makeDesktopItem {
     name = "unciv";
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/yairm210/Unciv/releases/download/${version}/Unciv.jar";
-    hash = "sha256-J3OewOILoZD18y5xSjbhhlBBJz6zX3h1gtH4KYO6+Rk=";
+    hash = "sha256-xF9Y6pil7UZzrN0k/2qZ/FKSj7WudRwF3u167Sz3RyA=";
   };
 
   dontUnpack = true;
