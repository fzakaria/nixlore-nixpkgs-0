From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/34] libndtypes: fix license
Date: Fri, 13 Nov 2026 11:32:16 +0000
Message-ID: <587622.patch.10b20d482fb0@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/10b20d482fb00b5c87e2e748e82c22fa710265a5
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/li/libndtypes/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libndtypes/package.nix b/pkgs/by-name/li/libndtypes/package.nix
index a1facac3fd50..9b2847854e1d 100644
--- a/pkgs/by-name/li/libndtypes/package.nix
+++ b/pkgs/by-name/li/libndtypes/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Dynamic types for data description and in-memory computations";
     homepage = "https://xnd.io/";
-    license = lib.licenses.bsdOriginal;
+    license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.costrouc ];
   };
 }
