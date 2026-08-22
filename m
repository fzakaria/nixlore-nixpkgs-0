From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apidog: 2.8.42 -> 2.8.43
Date: Sat, 22 Aug 2026 13:16:56 +0000
Message-ID: <555396.patch.8e60410e5576@nixpkgs.nixlore.dev>
In-Reply-To: <555396@nixpkgs.nixlore.dev>
References: <555396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555396/commits/8e60410e557664d73254e4b06298688f90c13ec5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apidog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index ba3a5d136bb9..d27e6820de94 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "apidog";
-  version = "2.8.42";
+  version = "2.8.43";
 
   src = fetchurl {
     url = "https://file-assets.apidog.com/download/${version}/Apidog-${version}.AppImage";
-    hash = "sha256-BKhnOcJctfw3z3/q8RPq0OuAJcM1kF0e1LH3O9BI2Tw=";
+    hash = "sha256-j58S8fwOuHcb/9pAmUo0WnjFujCkF3RNPu1J0SutVyA=";
   };
 
   appimageContents = appimageTools.extract {
