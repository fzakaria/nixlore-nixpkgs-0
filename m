From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] python3Packages.doublemetaphone: fix license
Date: Fri, 13 Nov 2026 11:31:59 +0000
Message-ID: <587622.patch.0d494e853d1b@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/0d494e853d1bee4b04a76675c3ae47f4113addbd
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/doublemetaphone/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/doublemetaphone/default.nix b/pkgs/development/python-modules/doublemetaphone/default.nix
index 9613e338b767..893951e288fa 100644
--- a/pkgs/development/python-modules/doublemetaphone/default.nix
+++ b/pkgs/development/python-modules/doublemetaphone/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python wrapper for Double Metaphone phonetic encoding algorithm";
     homepage = "https://github.com/dedupeio/doublemetaphone";
-    license = lib.licenses.artistic1;
+    license = lib.licenses.artistic2;
     maintainers = with lib.maintainers; [ daniel-fahey ];
   };
 }
