From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liberfa: set license to bsd3
Date: Thu, 23 Apr 2026 13:13:52 +0000
Message-ID: <512777.patch.b3ede4a12350@nixpkgs.nixlore.dev>
In-Reply-To: <512777@nixpkgs.nixlore.dev>
References: <512777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512777/commits/b3ede4a1235054234b825fdfdc5e1b5a8d7c5594
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liberfa/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/liberfa/package.nix b/pkgs/by-name/li/liberfa/package.nix
index 70fcb92b6cea..425206bf1b6b 100644
--- a/pkgs/by-name/li/liberfa/package.nix
+++ b/pkgs/by-name/li/liberfa/package.nix
@@ -24,9 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Essential Routines for Fundamental Astronomy";
     homepage = "https://github.com/liberfa/erfa";
     maintainers = with lib.maintainers; [ mir06 ];
-    license = {
-      url = "https://github.com/liberfa/erfa/blob/master/LICENSE";
-      free = true;
-    };
+    license = lib.licenses.bsd3;
   };
 })
