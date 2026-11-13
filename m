From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/34] libxnd: fix license
Date: Fri, 13 Nov 2026 11:32:17 +0000
Message-ID: <587622.patch.2a8b57a5b777@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/2a8b57a5b777ffb7a90dc79467dcb13354d2c682
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/li/libxnd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libxnd/package.nix b/pkgs/by-name/li/libxnd/package.nix
index 205e9425a74e..ee3754e71c91 100644
--- a/pkgs/by-name/li/libxnd/package.nix
+++ b/pkgs/by-name/li/libxnd/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
   meta = {
     description = "C library for managing typed memory blocks and Python container module";
     homepage = "https://xnd.io/";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ costrouc ];
   };
 }
