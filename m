From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apidog: 2.8.49 -> 2.8.50
Date: Tue, 13 Oct 2026 22:55:05 +0000
Message-ID: <573814.patch.3907f100756a@nixpkgs.nixlore.dev>
In-Reply-To: <573814@nixpkgs.nixlore.dev>
References: <573814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573814/commits/3907f100756abeb490cb595203a33324655e549c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apidog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index 125017415a1e..585755320853 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "apidog";
-  version = "2.8.49";
+  version = "2.8.50";
 
   src = fetchurl {
     url = "https://file-assets.apidog.com/download/${version}/Apidog-${version}.AppImage";
-    hash = "sha256-FLngkXkwo3oiDNbB0wVJFoJKs60wWCNB5wVjieq3tgQ=";
+    hash = "sha256-ywV0McuFLrwzDHk0IewnZzG0pXI6+cHDLSyd4iVWVWI=";
   };
 
   appimageContents = appimageTools.extract {
