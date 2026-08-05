From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.27.10 -> 1.27.19
Date: Wed, 05 Aug 2026 22:08:35 +0000
Message-ID: <549688.patch.573cc32fb8e3@nixpkgs.nixlore.dev>
In-Reply-To: <549688@nixpkgs.nixlore.dev>
References: <549688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549688/commits/573cc32fb8e3c025670fc850d02154f7b56e0e28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index eb3096da5395..ec42b0d34fab 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "remnote";
-  version = "1.27.10";
+  version = "1.27.19";
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${version}.AppImage";
-    hash = "sha256-FlfqI/Ej9lgzDiVzsbD6FJaGos9+JvN04lKTj3kHdIg=";
+    hash = "sha256-efu5QQRzZan6S0mfNuxnCJMGnLCM+BSwMXpAqOPrqhI=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
