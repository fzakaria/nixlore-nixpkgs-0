From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] treewide: rename all references to xorg.fontbitstream100dpi to font-bitstream-100dpi
Date: Sat, 10 Jan 2026 21:52:10 +0000
Message-ID: <478832.patch.7d52f0fbdbb0@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/7d52f0fbdbb0e2106684b69d2a2dff332ff663ed
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/x3/x3270/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index a630bb845422..961d31639c20 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -15,7 +15,7 @@
   font-adobe-utopia-100dpi,
   font-bh-100dpi,
   font-bh-lucidatypewriter-100dpi,
-  fontbitstream100dpi,
+  font-bitstream-100dpi,
   tcl,
   ncurses,
   openssl,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     font-adobe-utopia-100dpi
     font-bh-100dpi
     font-bh-lucidatypewriter-100dpi
-    fontbitstream100dpi
+    font-bitstream-100dpi
     tcl
     ncurses
     expat
