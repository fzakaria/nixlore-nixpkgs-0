From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] sblim-sfcc: fix license
Date: Fri, 13 Nov 2026 11:32:05 +0000
Message-ID: <587622.patch.2ddd32a2eb09@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/2ddd32a2eb09728d3c3e401e09cef530a97d8abc
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/sb/sblim-sfcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sb/sblim-sfcc/package.nix b/pkgs/by-name/sb/sblim-sfcc/package.nix
index ce0ebffca886..cffff6669fc4 100644
--- a/pkgs/by-name/sb/sblim-sfcc/package.nix
+++ b/pkgs/by-name/sb/sblim-sfcc/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Small Footprint CIM Client Library";
     homepage = "https://sourceforge.net/projects/sblim/";
-    license = lib.licenses.cpl10;
+    license = lib.licenses.epl10;
     maintainers = [ ];
     platforms = lib.platforms.unix;
   };
